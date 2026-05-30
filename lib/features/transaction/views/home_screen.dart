import 'package:expensetrackerapp/features/transaction/views/dashboard_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:expensetrackerapp/features/transaction/providers/transaction_provider.dart';
import 'package:expensetrackerapp/features/transaction/views/history_screen.dart';
import 'package:expensetrackerapp/features/transaction/views/receipt_screen.dart';
import 'package:expensetrackerapp/features/transaction/views/reminder_screen.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bottomNavBar = ref.watch(bottomNavIndexProvider);
    List<Widget> screens = [
      DashboardScreen(),
      ReceiptScreen(),
      ReminderScreen(),
      HistoryScreen(),
    ];

    return Scaffold(
      body: screens[bottomNavBar],
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.orange,
        onPressed: () {
          context.push('/form');
        },
        shape: CircleBorder(),
        child: Icon(Icons.add),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: BottomAppBar(
        height: 56,
        padding: EdgeInsets.only(top: 4, bottom: 4),
        shape: CircularNotchedRectangle(),
        notchMargin: 5,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Row(
            children: [
              SizedBox(width: 2),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: InkWell(
                  onTap: () {
                    ref.read(bottomNavIndexProvider.notifier).state = 0;
                  },
                  child: Icon(
                    Icons.home,
                    color: bottomNavBar == 0 ? Colors.purple : Colors.grey,
                    size: 32,
                  ),
                ),
              ),
              SizedBox(width: 24),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: InkWell(
                  onTap: () {
                    ref.read(bottomNavIndexProvider.notifier).state = 1;
                  },
                  child: Icon(
                    Icons.assignment,
                    color: bottomNavBar == 1 ? Colors.purple : Colors.grey,
                    size: 32,
                  ),
                ),
              ),
              Spacer(),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: InkWell(
                  onTap: () {
                    ref.read(bottomNavIndexProvider.notifier).state = 2;
                  },
                  child: Icon(
                    Icons.bar_chart,
                    color: bottomNavBar == 2 ? Colors.purple : Colors.grey,
                    size: 32,
                  ),
                ),
              ),
              SizedBox(width: 24),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: InkWell(
                  onTap: () {
                    ref.read(bottomNavIndexProvider.notifier).state = 3;
                  },
                  child: Icon(
                    Icons.notifications,
                    color: bottomNavBar == 3 ? Colors.purple : Colors.grey,
                    size: 32,
                  ),
                ),
              ),
              SizedBox(width: 2),
            ],
          ),
        ),
      ),
    );
  }
}
