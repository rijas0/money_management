import 'package:flutter/material.dart';
import 'package:money_mangement/db/category/category_controller.dart';
import 'package:money_mangement/db/transaction/transaction_controller.dart';
import 'package:money_mangement/models/category/category_moderl.dart';
import 'package:money_mangement/models/transaction/transaction_model.dart';
import 'package:money_mangement/screens/widgets/category_popup.dart';

class ScreenAddTransaction extends StatefulWidget {
  const ScreenAddTransaction({super.key});
  static const routeName = 'add-transaction';

  @override
  State<ScreenAddTransaction> createState() => _ScreenAddTransactionState();
}

class _ScreenAddTransactionState extends State<ScreenAddTransaction> {
  DateTime? selectedDate;
  CategoryType? selectedCtType;
  CategoryModel? selectedCtModel;
  String? curruntSelected;

  final _purposeController = TextEditingController();
  final _amountController = TextEditingController();

  @override
  void initState() {
    categoryDb.instance.refreshUI();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Add Transaction'),),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextFormField(
                controller: _purposeController,
                keyboardType: TextInputType.text,
                decoration: InputDecoration(
                  hintText: "Purpose",
                  border: OutlineInputBorder(),
                ),
              ),
              SizedBox(height: 20),
              TextFormField(
                controller: _amountController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  hintText: "Amount",
                  border: OutlineInputBorder(),
                ),
              ),
              SizedBox(height: 20),
              TextButton.icon(
                onPressed: () async {
                  final selectedDateTemp = await showDatePicker(
                    context: context,
                    firstDate: DateTime.now().subtract(Duration(days: 30)),
                    lastDate: DateTime.now(),
                    currentDate: DateTime.now(),
                  );
                  if (selectedDateTemp == null) {
                    return;
                  } else {
                    setState(() {
                      selectedDate = selectedDateTemp;
                    });
                  }
                },
                icon: Icon(Icons.calendar_month),
                label: Text(
                  selectedDate == null
                      ? 'Select Date'
                      : selectedDate.toString(),
                ),
              ),
              RadioGroup(
                onChanged: (value) {
                  setState(() {
                    selectedCtType = value;
                    curruntSelected = null;
                  });
                },
                groupValue: selectedCtType,
                child: Row(
                  children: [
                    Radio(value: CategoryType.income),
                    Text('Income'),
                    Radio(value: CategoryType.expense),
                    Text('Expense'),
                  ],
                ),
              ),
              DropdownButton(
                value: curruntSelected,
                hint: Text('Choose category'),
                items:
                    (selectedCtType == CategoryType.income
                            ? categoryDb.instance.incomeListNotifier
                            : categoryDb.instance.expenseListNotifier)
                        .value
                        .map((e) {
                          return DropdownMenuItem(
                            onTap: () {
                              selectedCtModel = e;
                            },
                            value: e.id,
                            child: Text(e.name),
                          );
                        })
                        .toList(),
                onChanged: (value) {
                  setState(() {
                    curruntSelected = value;
                  });
                },
              ),
              ElevatedButton(onPressed: (){
                addTransaction();
                Navigator.of(context).pop();
              }, child: Text('Submit')),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> addTransaction() async {
    final purpose = _purposeController.text;
    final amount = _amountController.text;
    if (purpose.isEmpty) {
      return;
    }
    if (amount.isEmpty) {
      return;
    }
    if (selectedDate == null) {
      return;
    }
    if (selectedCtType == null) {
      return;
    }
    if (selectedCtModel == null) {
      return;
    }

    final finalAmount = double.tryParse(amount);
    if (finalAmount == null) {
      return;
    }
    final dataObject = TransactionModel(
      purpose: purpose,
      amount: finalAmount,
      date: selectedDate!,
      categoryType: selectedCtType!,
      categoryName: selectedCtModel!,
    );

    await TransactionController.instace.addTransactionData(dataObject);
  }
}
