import 'package:flutter/material.dart';
import 'package:expensetrackerapp/features/transaction/models/transaction_model.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';

class TransactionCard extends StatelessWidget {
  final TransactionModel transaction;
  const TransactionCard({super.key, required this.transaction});

  @override
  Widget build(BuildContext context) {
    final formatBalance = NumberFormat.currency(locale: 'id_ID', symbol: 'Rp');
    String formatAmount = formatBalance.format(transaction.amount);
    return Card(
      child: ListTile(
        leading: CircleAvatar(
          child: transaction.type == 'outcome'
              ? Icon(Icons.shopping_cart)
              : Icon(Icons.attach_money),
          backgroundColor: transaction.type == 'outcome'
              ? Colors.red
              : Colors.green,
        ),
        title: Text(
          transaction.name!,
          style: GoogleFonts.poppins(color: Colors.black, fontSize: 16),
        ),
        subtitle: Text(DateFormat.yMMMd().format(transaction.date!)),
        trailing: Text(formatAmount),
      ),
    );
  }
}
