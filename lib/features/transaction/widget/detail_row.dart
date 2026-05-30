import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:expensetrackerapp/features/transaction/models/transaction_model.dart';

class DetailRow extends StatelessWidget {
  TransactionModel transaction;
  String? firstText;
  String? secondText;
  DetailRow({super.key, required this.transaction, this.firstText, this.secondText});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(12.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            firstText!,
            style: GoogleFonts.poppins(
              color: Colors.grey.shade600,
              fontSize: 16,
            ),
          ),
          Text(
            secondText!,
            style: GoogleFonts.poppins(color: Colors.black, fontSize: 16),
          ),
        ],
      ),
    );
  }
}
