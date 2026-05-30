import 'package:expensetrackerapp/features/transaction/models/transaction_model.dart';
import 'package:expensetrackerapp/features/transaction/views/dashboard_screen.dart';
import 'package:flutter/material.dart';
import 'package:alarm/alarm.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:expensetrackerapp/features/transaction/views/form_screen.dart';
import 'package:expensetrackerapp/features/transaction/views/home_screen.dart';
import 'package:expensetrackerapp/features/transaction/views/history_screen.dart';
import 'package:expensetrackerapp/features/transaction/views/reminder_screen.dart';
import 'package:expensetrackerapp/features/transaction/views/receipt_screen.dart';
import 'package:expensetrackerapp/features/transaction/views/detail_screen.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Alarm.init();

  runApp(ProviderScope(child: MyApp()));
}

final GoRouter _route = GoRouter(
  routes: <RouteBase>[
    GoRoute(path: '/', builder: (context, state) => HomeScreen()),
    GoRoute(path: '/dashboard', builder: (context, state) => DashboardScreen()),
    GoRoute(
      path: '/form',
      builder: (context, state) => FormScreen(),
      name: 'form',
    ),
    GoRoute(
      path: '/history',
      builder: (context, state) => HistoryScreen(),
      name: 'history',
    ),
    GoRoute(
      path: '/reminder',
      builder: (context, state) => ReminderScreen(),
      name: 'reminder',
    ),
    GoRoute(
      path: '/receipt',
      builder: (context, state) => ReceiptScreen(),
      name: 'receipt',
    ),
    GoRoute(
      path: '/detail',
      builder: (context, state) =>
          DetailScreen(transaction: state.extra as TransactionModel),
      name: 'detail',
    ),
  ],
);

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      routerConfig: _route,
      title: "Expense Tracker App",
    );
  }
}
