import 'package:expensetrackerapp/features/transaction/models/transaction_model.dart';
import 'package:flutter/material.dart';
import 'package:expensetrackerapp/features/transaction/widget/image_box.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:expensetrackerapp/features/transaction/widget/custom_elevated_button.dart';
import 'package:expensetrackerapp/features/transaction/widget/textfield_button.dart';
import 'package:expensetrackerapp/features/transaction/widget/custom_alert_dialog.dart';
import 'package:expensetrackerapp/features/transaction/providers/transaction_provider.dart';

class FormScreen extends ConsumerStatefulWidget {
  const FormScreen({super.key});

  @override
  ConsumerState<FormScreen> createState() => _FormScreenState();
}

class _FormScreenState extends ConsumerState<FormScreen> {
  late TextEditingController _nameController;
  late TextEditingController _datePickerController;
  late TextEditingController _categoryPickerController;
  late TextEditingController _descriptionController;
  late TextEditingController _totalAmountController;
  @override
  void initState() {
    super.initState();

    _datePickerController = TextEditingController();
    _categoryPickerController = TextEditingController();
    _descriptionController = TextEditingController();
    _totalAmountController = TextEditingController();
    _nameController = TextEditingController();
  }

  @override
  void dispose() {
    _nameController.dispose();
    _datePickerController.dispose();
    _categoryPickerController.dispose();
    _descriptionController.dispose();
    _totalAmountController.dispose();
    super.dispose();
  }

  List<String> incomeCategory = [
    "Salary",
    "Business",
    "Investment",
    "Loan",
    "Gift",
    "Other",
  ];

  List<String> outcomeCategory = [
    "Food",
    "Clothing",
    "Transportation",
    "Entertainment",
    "Health",
    "Other",
  ];

  List<String> chosenCategory = [];

  Future<void> datePicking() async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (pickedDate != null) {
      String formattedDate =
          "${pickedDate.day}/${pickedDate.month}/${pickedDate.year}";
      _datePickerController.text = formattedDate;
      ref.read(datePickerProvider.notifier).state = pickedDate;
    }
  }

  void saveData() {
    if (_datePickerController.text.isEmpty) {
      ref.read(errorTextDateProvider.notifier).state = "Please Fill the Date!";
      return;
    }
    if (_categoryPickerController.text.isEmpty) {
      ref.read(errorTextCategoryProvider.notifier).state =
          "Please Fill the Category!";
      return;
    }
    if (_totalAmountController.text.isEmpty) {
      ref.read(errorTextTotalProvider.notifier).state =
          "Please Fill the Total!";
      return;
    }
    int? amountInNumber = int.tryParse(_totalAmountController.text);
    if (amountInNumber == null) {
      ref.read(errorTextTotalProvider.notifier).state =
          "Fill the Blank with Number!";
      return;
    }
    final firstImagePickerSet = ref.read(firstImagePickerProvider);
    final String? firstImagePicker = firstImagePickerSet?.path;

    final secondImagePickerSet = ref.read(secondImagePickerProvider);
    final String? secondImagePicker = secondImagePickerSet?.path;
    ref
        .read(loadTransactionProvider.notifier)
        .addData(
          TransactionModel(
            id: 'TRX${DateTime.now().millisecondsSinceEpoch}',
            name: _nameController.text,
            amount: amountInNumber,
            category: _categoryPickerController.text,
            type:
                ref.read(viewSegmentedButtonProvider.notifier).state.first ==
                    ViewType.income
                ? "income"
                : "outcome",
            date: ref.read(datePickerProvider.notifier).state = DateTime.now(),
            firstImage: firstImagePicker,
            secondImage: secondImagePicker != null ? secondImagePicker : null,
          ),
        );
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return CustomAlertDialog(
          title: "Success",
          onFirstConfirm: () {
            context.pop();
            context.pop();
          },
          content: "Data saved successfully",
        );
      },
    );
  }

  void showModalBottom() {
    ref.read(viewSegmentedButtonProvider.notifier).state.first ==
            ViewType.income
        ? chosenCategory = incomeCategory
        : chosenCategory = outcomeCategory;
    showModalBottomSheet(
      context: context,
      builder: (context) {
        return ListView.builder(
          itemCount: chosenCategory.length,
          itemBuilder: (context, index) {
            return ListTile(
              title: Text(chosenCategory[index]),
              onTap: () {
                _categoryPickerController.text = chosenCategory[index];
                Navigator.pop(context);
              },
            );
          },
        );
      },
    );
  }

  Widget build(BuildContext context) {
    final selectedviewSegmentedButton = ref.watch(viewSegmentedButtonProvider);
    final errorTextName = ref.watch(errorTextNameProvider);
    final errorTextDate = ref.watch(errorTextDateProvider);
    final errorTextCategory = ref.watch(errorTextCategoryProvider);
    final errorTextTotal = ref.watch(errorTextTotalProvider);
    var now = DateTime.now();

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () {
            if (context.canPop()) {
              context.pop();
            } else {
              context.go('/');
            }
          },
        ),
        centerTitle: true,
        title: Text(
          "Add New Expense",
          style: GoogleFonts.poppins(
            color: Colors.purple,
            fontSize: 16,
          ),
        ),
      ),
      body: Column(
        children: [
          SizedBox(height: 28),
          Center(
            child: SegmentedButton<ViewType>(
              showSelectedIcon: false,
              segments: [
                ButtonSegment(
                  value: ViewType.outcome,
                  label: Text(
                    "Outcome",
                    style: GoogleFonts.poppins(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                ButtonSegment(
                  value: ViewType.income,
                  label: Text(
                    "Income",
                    style: GoogleFonts.poppins(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
              selected: selectedviewSegmentedButton,
              onSelectionChanged: (onSelected) {
                ref.read(viewSegmentedButtonProvider.notifier).state =
                    onSelected;
              },
              style: SegmentedButton.styleFrom(
                padding: EdgeInsets.only(left: 42, right: 42),
                selectedBackgroundColor: Colors.purple,
                selectedForegroundColor: Colors.white,
                backgroundColor: const Color.fromARGB(255, 230, 229, 229),
                foregroundColor: Colors.purple,
              ),
            ),
          ),

          SizedBox(height: 20),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  TextfieldButton(
                    control: _datePickerController,
                    hint: "${now.day}/${now.month}/${now.year}",
                    suffix: Icons.calendar_month,
                    tap: datePicking,
                    readStatus: true,
                    errorMessage: errorTextDate,
                  ),

                  SizedBox(height: 16),
                  TextfieldButton(
                    control: _nameController,
                    hint: "What's the name?",
                    suffix: Icons.edit,
                    tap: () {},
                    readStatus: false,
                    errorMessage: errorTextName,
                  ),
                  SizedBox(height: 16),
                  TextfieldButton(
                    control: _categoryPickerController,
                    hint: "Choose a category",
                    suffix: Icons.arrow_downward,
                    tap: showModalBottom,
                    readStatus: true,
                    errorMessage: errorTextCategory,
                  ),

                  SizedBox(height: 16),

                  TextfieldButton(
                    control: _descriptionController,
                    hint: "Description ( Optional ) ",
                    suffix: Icons.edit,
                    tap: () {},
                    readStatus: false,
                    errorMessage: null,
                  ),

                  SizedBox(height: 16),

                  TextfieldButton(
                    control: _totalAmountController,
                    hint: "Total",
                    suffix: Icons.edit,
                    tap: () {},
                    readStatus: false,
                    errorMessage: errorTextTotal,
                  ),
                  SizedBox(height: 20),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 36),
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "${ref.read(viewSegmentedButtonProvider.notifier).state.first == ViewType.income ? "Incomes" : "OutComes"} Receipt Images",
                        style: GoogleFonts.poppins(
                          fontSize: 12,
                          color: Colors.grey,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 24),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        ImageBox(
                          widthCount: 148,
                          heightCount: 148,
                          isFirstBox: true,
                        ),
                        SizedBox(width: 20),
                        ImageBox(
                          widthCount: 148,
                          heightCount: 148,
                          isFirstBox: false,
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 24),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        CustomElevatedButton(
                          pressed: () {
                            context.pop();
                          },
                          textInButton: "Cancel",
                        ),
                        SizedBox(width: 20),
                        CustomElevatedButton(
                          pressed: () {
                            saveData();
                          },
                          textInButton: "Save",
                        ),
                      ],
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
