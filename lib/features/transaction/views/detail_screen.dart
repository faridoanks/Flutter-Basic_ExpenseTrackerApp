import 'dart:io';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:expensetrackerapp/features/transaction/models/transaction_model.dart';
import 'package:expensetrackerapp/features/transaction/widget/detail_row.dart';

class DetailScreen extends ConsumerWidget {
  TransactionModel? transaction;
  DetailScreen({super.key, required this.transaction});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final fixFormat = DateFormat('d MMM, yyyy').format(transaction!.date!);
    final amountFormat = NumberFormat.currency(
      locale: 'id',
      symbol: 'Rp ',
      decimalDigits: 0,
    ).format(transaction!.amount!);
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          "Edit Screen",
          style: GoogleFonts.poppins(color: Colors.purple, fontSize: 16),
        ),
        leading: IconButton(
          onPressed: () {
            if (context.canPop()) {
              context.pop();
            } else {
              context.go('/');
            }
          },
          icon: Icon(Icons.arrow_back, color: Colors.black),
        ),
      ),
      body: SingleChildScrollView(
        child: Center(
          child: Column(
            children: [
              Hero(
                tag: transaction!.id.toString(),
                child: Container(
                  child: transaction!.firstImage != null
                      ? CircleAvatar(
                          radius: 52,
                          backgroundImage: FileImage(
                            File(transaction!.firstImage!),
                          ),
                        )
                      : CircleAvatar(
                          radius: 52,
                          child: Icon(Icons.add, color: Colors.orange),
                        ),
                ),
              ),
              SizedBox(height: 24),
              Text(
                "${transaction!.name}",
                style: GoogleFonts.poppins(fontSize: 12, color: Colors.black),
              ),
              SizedBox(height: 12),
              transaction!.type == "income"
                  ? Text(
                      "${amountFormat}",
                      style: GoogleFonts.poppins(
                        fontSize: 20,
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                    )
                  : Text(
                      "- ${amountFormat}",
                      style: GoogleFonts.poppins(
                        fontSize: 20,
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
              SizedBox(height: 12),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  color: Colors.grey.shade100,
                ),
                child: Text(
                  transaction!.category!,
                  style: GoogleFonts.poppins(fontSize: 12),
                ),
              ),
              SizedBox(height: 40),
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  color: const Color.fromARGB(255, 206, 199, 199),
                ),
                height: 200,
                width: 300,
                child: Column(
                  children: [
                    DetailRow(transaction: transaction!, firstText: "Date", secondText: fixFormat),
                    DetailRow(transaction: transaction!, firstText: "Time", secondText: DateFormat('HH:mm').format(transaction!.date!)),
                    DetailRow(transaction: transaction!, firstText: "ID", secondText: transaction!.id,),
                  ],
                ),
              ),
              SizedBox(height: 16),
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  color: const Color.fromARGB(255, 206, 199, 199),
                ),
                height: 200,
                width: 300,
                child: Column(
                  children: [
                    DetailRow(transaction: transaction!, firstText: "Type", secondText: transaction!.type,),
                    DetailRow(transaction: transaction!, firstText: "Amount", secondText: amountFormat,)
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
