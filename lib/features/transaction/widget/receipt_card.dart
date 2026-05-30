import 'dart:io';
import 'package:flutter/material.dart';
import 'package:expensetrackerapp/features/transaction/models/transaction_model.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';

class ReceiptCard extends ConsumerWidget {
  TransactionModel transactions;
  ReceiptCard({super.key, required this.transactions});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final fixFormat = DateFormat.yMMMd().format(transactions.date!);
    return Container(
      color: Colors.white,
      padding: EdgeInsets.all(6),
      child: Row(
        children: [
          Hero(
            tag: transactions.id.toString(),
            child: Container(
              width: 60,
              height: 60,
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.black),
              ),
              child: transactions.firstImage == null
                  ? Center(child: Icon(Icons.add, color: Colors.orange))
                  : Image.file(File(transactions.firstImage!)),
            ),
          ),
          SizedBox(width: 4),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  transactions.name!,
                  style: GoogleFonts.poppins(
                    color: Colors.grey,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  fixFormat,
                  style: GoogleFonts.poppins(
                    color: Colors.purple,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  transactions.name!,
                  style: GoogleFonts.poppins(
                    color: Colors.grey,
                    fontSize: 12,
                  ),
                ),
                SizedBox(height: 4),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
