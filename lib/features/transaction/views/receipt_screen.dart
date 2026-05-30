import 'package:expensetrackerapp/features/transaction/models/transaction_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:go_router/go_router.dart';
import 'package:expensetrackerapp/features/transaction/widget/custom_search_engine.dart';
import 'package:expensetrackerapp/features/transaction/providers/transaction_provider.dart';
import 'package:expensetrackerapp/features/transaction/widget/transaction_card.dart';
import 'package:expensetrackerapp/features/transaction/widget/receipt_card.dart';

class ReceiptScreen extends ConsumerStatefulWidget {
  const ReceiptScreen({super.key});

  @override
  ConsumerState<ReceiptScreen> createState() => _ReceiptScreenState();
}

class _ReceiptScreenState extends ConsumerState<ReceiptScreen> {
  late TextEditingController _searchController;
  @override
  void initState() {
    super.initState();

    _searchController = TextEditingController();
  }

  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Widget build(BuildContext context) {
    final searching = ref.watch(searchingProvider);
    final loadRef = ref.watch(loadTransactionProvider);
    List<TransactionModel> filterResult = [];

    if (searching == '') {
      filterResult = loadRef;
    } else if (_searchController.text.isNotEmpty) {
      filterResult = loadRef
          .where(
            (result) =>
                result.name!.toLowerCase().contains(searching.toLowerCase()),
          )
          .toList();
    }

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        centerTitle: true,
        title: Text(
          "Receipt",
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
      body: Column(
        children: [
          CustomSearchEngine(
            control: _searchController,
            hint: "Search your incomes and outcomes.....",
            changed: (userText) {
              ref.read(searchingProvider.notifier).state = userText;
            },
            preffix: Icons.search,
          ),
          Expanded(
            child: filterResult.length == 0
                ? Center(
                    child: Text(
                      "Data not found.",
                      style: GoogleFonts.poppins(
                        color: Colors.black,
                        fontSize: 16,
                      ),
                    ),
                  )
                : ListView.builder(
                    itemCount: filterResult.length,
                    itemBuilder: (context, index) {
                      return GestureDetector(
                        onTap: () {
                          context.go(
                            '/detail',
                            extra: filterResult[index],
                          );
                        },
                        child: ReceiptCard(transactions: filterResult[index]),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
