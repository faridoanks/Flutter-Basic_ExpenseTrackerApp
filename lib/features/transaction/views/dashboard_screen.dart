import 'package:flutter/material.dart';
import 'package:expensetrackerapp/features/transaction/providers/counting_provider.dart';
import 'package:expensetrackerapp/features/transaction/providers/transaction_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:expensetrackerapp/features/transaction/models/transaction_model.dart';
import 'package:expensetrackerapp/features/transaction/widget/transaction_card.dart';

class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final totalBalance = ref.watch(totalBalanceProvider);
    final todayTransaction = ref.watch(todayListTransactionProvider);
    final weeklytransaction = ref.watch(weeklyListTransactionProvider);
    final monthlyTransaction = ref.watch(monthlyListTransactionProvider);
    final monthlyChart = ref.watch(monthlyChartProvider);
    final monthName = ref.watch(monthNameProvider);
    final navBar = ref.watch(navIndexProvider);
    final formatBalance = NumberFormat.currency(locale: 'id', symbol: 'Rp ', decimalDigits: 0);
    String formatRupiah = formatBalance.format(totalBalance);
    List<String> month = [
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

    List<TransactionModel> activeData = [];
    if (navBar == 0) {
      activeData = todayTransaction;
    } else if (navBar == 1) {
      activeData = weeklytransaction;
    } else if (navBar == 2) {
      activeData = monthlyTransaction;
    }

    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topRight,
          end: Alignment.bottomLeft,
          colors: [Colors.purple, Colors.yellow.shade800],
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(height: 80),
          Expanded(
            child: Container(
              padding: EdgeInsets.only(left: 20, top: 20),
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(20),
                  topRight: Radius.circular(20),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text("Balance", style: GoogleFonts.poppins(fontSize: 16)),
                  SizedBox(height: 16),
                  Text(
                    formatRupiah,
                    style: GoogleFonts.poppins(
                      fontSize: 36,
                      color: const Color.fromARGB(255, 85, 38, 94),
                    ),
                  ),
                  SizedBox(height: 24),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Container(
                      height: 200,
                      width: 600,
                      margin: EdgeInsets.only(right: 20),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                        color: const Color.fromARGB(255, 85, 38, 94),
                      ),
                      child: Column(
                        children: [
                          SizedBox(height: 8),
                          Text(
                            monthName,
                            style: GoogleFonts.poppins(
                              fontSize: 16,
                              color: Colors.white,
                            ),
                          ),
                          Expanded(
                            child: Padding(
                              padding: const EdgeInsets.all(16.0),
                              child: BarChart(
                                BarChartData(
                                  borderData: FlBorderData(show: false),
                                  gridData: FlGridData(show: false),
                    
                                  titlesData: FlTitlesData(
                                    leftTitles: AxisTitles(
                                      sideTitles: SideTitles(
                                        showTitles: true,
                                        reservedSize: 60,
                                        getTitlesWidget: (value, meta) {
                                          return SideTitleWidget(
                                            child: Text(
                                              value.toString(),
                                              style: GoogleFonts.poppins(
                                                fontSize: 10,
                                                color: Colors.white,
                                              ),
                                            ),
                                            axisSide: meta.axisSide,
                                          );
                                        },
                                      ),
                                    ),
                                    topTitles: AxisTitles(
                                      sideTitles: SideTitles(showTitles: false),
                                    ),
                                    rightTitles: AxisTitles(
                                      sideTitles: SideTitles(showTitles: false),
                                    ),
                                    bottomTitles: AxisTitles(
                                      sideTitles: SideTitles(
                                        showTitles: true,
                                        interval: 1,
                                        reservedSize: 22,
                                        getTitlesWidget: (value, meta) {
                                          int indexBar = value.toInt();
                    
                                          if (indexBar < 0 || indexBar > 11) {
                                            return const SideTitleWidget(
                                              axisSide: AxisSide.bottom,
                                              child: Text(''),
                                            );
                                          }
                                          String namemonth = month[indexBar]
                                              .substring(0, 3);
                                          return SideTitleWidget(
                                            axisSide: meta.axisSide,
                                            child: Text(
                                              namemonth,
                                              style: GoogleFonts.poppins(
                                                fontSize: 10,
                                                color: Colors.white,
                                              ),
                                            ),
                                          );
                                        },
                                      ),
                                    ),
                                  ),
                                  barGroups: [
                                    BarChartGroupData(
                                      x: 0,
                                      barRods: [
                                        BarChartRodData(
                                          toY: monthlyChart[0].toDouble(),
                                          color: Colors.white,
                                        ),
                                      ],
                                    ),
                                    BarChartGroupData(
                                      x: 1,
                                      barRods: [
                                        BarChartRodData(
                                          toY: monthlyChart[1].toDouble(),
                                          color: Colors.white,
                                        ),
                                      ],
                                    ),
                                    BarChartGroupData(
                                      x: 2,
                                      barRods: [
                                        BarChartRodData(
                                          toY: monthlyChart[2].toDouble(),
                                          color: Colors.white,
                                        ),
                                      ],
                                    ),
                                    BarChartGroupData(
                                      x: 3,
                                      barRods: [
                                        BarChartRodData(
                                          toY: monthlyChart[3].toDouble(),
                                          color: Colors.white,
                                        ),
                                      ],
                                    ),
                                    BarChartGroupData(
                                      x: 4,
                                      barRods: [
                                        BarChartRodData(
                                          toY: monthlyChart[4].toDouble(),
                                          color: Colors.white,
                                        ),
                                      ],
                                    ),
                                    BarChartGroupData(
                                      x: 5,
                                      barRods: [
                                        BarChartRodData(
                                          toY: monthlyChart[5].toDouble(),
                                          color: Colors.white,
                                        ),
                                      ],
                                    ),
                                    BarChartGroupData(
                                      x: 6,
                                      barRods: [
                                        BarChartRodData(
                                          toY: monthlyChart[6].toDouble(),
                                          color: Colors.white,
                                        ),
                                      ],
                                    ),
                                    BarChartGroupData(
                                      x: 7,
                                      barRods: [
                                        BarChartRodData(
                                          toY: monthlyChart[7].toDouble(),
                                          color: Colors.white,
                                        ),
                                      ],
                                    ),
                                    BarChartGroupData(
                                      x: 8,
                                      barRods: [
                                        BarChartRodData(
                                          toY: monthlyChart[8].toDouble(),
                                          color: Colors.white,
                                        ),
                                      ],
                                    ),
                                    BarChartGroupData(
                                      x: 9,
                                      barRods: [
                                        BarChartRodData(
                                          toY: monthlyChart[9].toDouble(),
                                          color: Colors.white,
                                        ),
                                      ],
                                    ),
                                    BarChartGroupData(
                                      x: 10,
                                      barRods: [
                                        BarChartRodData(
                                          toY: monthlyChart[10].toDouble(),
                                          color: Colors.white,
                                        ),
                                      ],
                                    ),
                                    BarChartGroupData(
                                      x: 11,
                                      barRods: [
                                        BarChartRodData(
                                          toY: monthlyChart[11].toDouble(),
                                          color: Colors.white,
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: MediaQuery.of(context).size.height * 0.02),
                  Padding(
                    padding: const EdgeInsets.only(right: 16),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        GestureDetector(
                          onTap: () {
                            ref.read(navIndexProvider.notifier).state = 0;
                          },
                          child: Container(
                            height: 32,
                            width: 100,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(16),
                              color: navBar == 0
                                  ? const Color.fromARGB(255, 173, 150, 177)
                                  : Color.fromARGB(255, 202, 201, 201),
                            ),
                            child: Center(
                              child: Text(
                                "Today",
                                style: GoogleFonts.poppins(
                                  fontSize: 12,
                                  color: Colors.black,
                                ),
                              ),
                            ),
                          ),
                        ),
                        SizedBox(width: 10),
                        GestureDetector(
                          onTap: () {
                            ref.read(navIndexProvider.notifier).state = 1;
                          },
                          child: Container(
                            height: 32,
                            width: 100,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(16),
                              color: navBar == 1
                                  ? const Color.fromARGB(255, 173, 150, 177)
                                  : Color.fromARGB(255, 202, 201, 201),
                            ),
                            child: Center(
                              child: Text(
                                "Weekly",
                                style: GoogleFonts.poppins(
                                  fontSize: 12,
                                  color: Colors.black,
                                ),
                              ),
                            ),
                          ),
                        ),
                        SizedBox(width: 10),
                        GestureDetector(
                          onTap: () {
                            ref.read(navIndexProvider.notifier).state = 2;
                          },
                          child: Container(
                            height: 32,
                            width: 100,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(16),
                              color: navBar == 2
                                  ? const Color.fromARGB(255, 173, 150, 177)
                                  : Color.fromARGB(255, 202, 201, 201),
                            ),
                            child: Center(
                              child: Text(
                                "Monthly",
                                style: GoogleFonts.poppins(
                                  fontSize: 12,
                                  color: Colors.black,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: MediaQuery.of(context).size.height * 0.02),
                  Expanded(
                    child: activeData.isEmpty
                        ? Center(
                            child: Text(
                              'No Data',
                              style: GoogleFonts.poppins(
                                fontSize: 16,
                                color: Colors.black,
                              ),
                            ),
                          )
                        : ListView.builder(
                            itemCount: activeData.length,
                            itemBuilder: (context, index) {
                              return TransactionCard(
                                transaction: activeData[index],
                              );
                            },
                          ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
