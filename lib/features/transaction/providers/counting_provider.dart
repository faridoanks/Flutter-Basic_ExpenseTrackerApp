import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:expensetrackerapp/features/transaction/models/transaction_model.dart';
import 'package:expensetrackerapp/features/transaction/providers/transaction_provider.dart';

final incomeTotalProvider = Provider<int>((ref) {
  final loadRef = ref.watch(loadTransactionProvider);
  int totalIncome = 0;

  for (var transaction in loadRef) {
    if (transaction.type == 'income') {
      totalIncome += transaction.amount!;
    }
  }
  return totalIncome;
});

final outcomeTotalProvider = Provider<int>((ref) {
  final loadRef = ref.watch(loadTransactionProvider);
  int totalOutcome = 0;
  for (var transaction in loadRef) {
    if (transaction.type == 'outcome') {
      totalOutcome += transaction.amount!;
    }
  }
  return totalOutcome;
});

final todayListTransactionProvider = Provider<List<TransactionModel>>((ref) {
  final loadRef = ref.watch(loadTransactionProvider);
  List<TransactionModel> totalToday = [];
  DateTime now = DateTime.now();

  for (var transaction in loadRef) {
    if (transaction.date!.day == now.day &&
        transaction.date!.month == now.month &&
        transaction.date!.year == now.year) {
      totalToday = [...totalToday, transaction];
    }
  }
  return totalToday;
});

final todayTotalTransactionProvider = Provider<int>((ref) {
  final loadRef = ref.watch(loadTransactionProvider);
  int totalToday = 0;
  DateTime now = DateTime.now();

  for (var transaction in loadRef) {
    if (transaction.date!.day == now.day &&
        transaction.date!.month == now.month &&
        transaction.date!.year == now.year) {
      totalToday += transaction.amount!;
    }
  }
  return totalToday;
});

final weeklyTotalTransactionProvider = Provider<int>((ref) {
  final loadRef = ref.watch(loadTransactionProvider);
  int totalWeekly = 0;
  DateTime now = DateTime.now();
  //String dateFormat = DateFormat('EEEE, d MMMM yyyy', 'id_ID').format(now);

  DateTime sevenDaysAgo = now.subtract(Duration(days: 7));

  for (var transaction in loadRef) {
    if (transaction.date!.isAfter(sevenDaysAgo)) {
      totalWeekly += transaction.amount!;
    }
  }
  return totalWeekly;
});

final weeklyListTransactionProvider = Provider<List<TransactionModel>>((ref) {
  final loadRef = ref.watch(loadTransactionProvider);
  List<TransactionModel> totalWeekly = [];

  DateTime now = DateTime.now();
  DateTime sevenDaysAgo = now.subtract(Duration(days: 7));
  for (var transaction in loadRef) {
    if (transaction.date!.isAfter(sevenDaysAgo)) {
      totalWeekly = [...totalWeekly, transaction];
    }
  }
  return totalWeekly;
});

final monthlyChartProvider = Provider<List<int>>((ref) {
  List<int> monthlyTransaction = [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0];
  final loadRef = ref.watch(loadTransactionProvider);
  DateTime now = DateTime.now();

  for (var transaction in loadRef) {
    int targetMonthlyTransaction = transaction.date!.month - 1;
    if (transaction.type == 'outcome') {
      if (transaction.date!.year != now.year) {
        continue;
      }
      monthlyTransaction[targetMonthlyTransaction] -= transaction.amount!;
    } else if (transaction.type == 'income') {
      if (transaction.date!.year != now.year) {
        continue;
      }
      monthlyTransaction[targetMonthlyTransaction] += transaction.amount!;
    }
  }
  return monthlyTransaction;
});

final monthlyListTransactionProvider = Provider<List<TransactionModel>>((ref) {
  final loadRef = ref.watch(loadTransactionProvider);
  List<TransactionModel> totalMonthly = [];

  DateTime now = DateTime.now();
  for (var transaction in loadRef) {
    if (transaction.date!.year == now.year) {
      totalMonthly = [...totalMonthly, transaction];
    }
  }
  return totalMonthly;
});

final showDataProvider = FutureProvider<List<TransactionModel>>((ref) async {
  final loadRef = ref.watch(loadTransactionProvider);
  return loadRef;
});

final activeDataProvider = FutureProvider<List<TransactionModel>>((ref) {
  final todayTransaction = ref.watch(todayListTransactionProvider);
  final weeklyTransaction = ref.watch(weeklyListTransactionProvider);
  final monthlyTransaction = ref.watch(monthlyListTransactionProvider);

  return [...todayTransaction, ...weeklyTransaction, ...monthlyTransaction];
});
