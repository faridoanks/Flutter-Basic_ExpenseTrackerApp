import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:expensetrackerapp/features/transaction/models/transaction_model.dart';
import 'package:expensetrackerapp/features/transaction/models/alarm_model.dart';
import 'package:expensetrackerapp/core/database/database_helper.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:image_picker/image_picker.dart';

class TransactionProvider extends Notifier<List<TransactionModel>> {
  final db = DatabaseHelper.instance;
  @override
  List<TransactionModel> build() {
    loadData();
    return [];
  }

  Future<void> loadData() async {
    final loadTransaction = await db.loadTransaction();

    final loadAll = loadTransaction
        .map((data) => TransactionModel.fromMap(data))
        .toList();

    state = loadAll;
  }

  Future<void> addData(TransactionModel transaction) async {
    int totalBalance = 0;

    for (var item in state) {
      if (item.type == 'outcome') {
        totalBalance -= item.amount!;
      } else if (item.type == 'income') {
        totalBalance += item.amount!;
      }
    }

    if (transaction.type == 'outcome' && totalBalance < 0) {
      return;
    }
    await db.insertTransaction(transaction);
    loadData();
  }

  Future<void> updateData(TransactionModel transaction) async {
    await db.updateTransaction(transaction);
    loadData();
  }

  Future<void> deleteData(int id) async {
    await db.deleteTransaction(id);
    loadData();
  }
}

final loadTransactionProvider =
    NotifierProvider<TransactionProvider, List<TransactionModel>>(() {
      return TransactionProvider();
    });



final totalBalanceProvider = Provider<int>((ref) {
  final loadRef = ref.watch(loadTransactionProvider);

  int totalBalance = 0;

  for (var transaction in loadRef) {
    if (transaction.type == 'income') {
      totalBalance += transaction.amount!;
    } else if (transaction.type == 'outcome') {
      totalBalance -= transaction.amount!;
    }
  }

  return totalBalance;
});

final monthNameProvider = Provider<String>((ref) {
  List<String> monthName = [
    'January',
    'February',
    'March',
    'April',
    'May',
    'June',
    'July',
    'August',
    'September',
    'October',
    'November',
    'December',
  ];
  DateTime now = DateTime.now();
  var nowMonth = now.month;

  return monthName[nowMonth - 1];
});

final navIndexProvider = StateProvider<int>((ref) {
  return 0;
});

final bottomNavIndexProvider = StateProvider<int>((ref) {
  return 0;
});

enum ViewType { outcome, income }

final viewSegmentedButtonProvider = StateProvider<Set<ViewType>>((ref) {
  return {ViewType.outcome};
});

final datePickerProvider = StateProvider<DateTime>((ref) {
  return DateTime.now();
});

final timePickerProvider = StateProvider<TimeOfDay>((ref) {
  return TimeOfDay.now();
});

final firstImagePickerProvider = StateProvider<XFile?>((ref) {
  return null;
});

final secondImagePickerProvider = StateProvider<XFile?>((ref) {
  return null;
});

final errorTextNameProvider = StateProvider<String?>((ref) {
  return null;
});

final errorTextDateProvider = StateProvider<String?>((ref) {
  return null;
});

final errorTextCategoryProvider = StateProvider<String?>((ref) {
  return null;
});

final errorTextTotalProvider = StateProvider<String?>((ref) {
  return null;
});

final errorTextTimeProvider = StateProvider<String?>((ref) {
  return null;
});

final errorTextRingtoneProvider = StateProvider<String?>((ref) {
  return null;
});

final searchingProvider = StateProvider<String>((ref) {
  return '';
});
