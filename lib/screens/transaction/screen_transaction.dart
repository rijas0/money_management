import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:intl/intl.dart';
import 'package:money_mangement/db/transaction/transaction_controller.dart';
import 'package:money_mangement/models/category/category_moderl.dart';
import 'package:money_mangement/models/transaction/transaction_model.dart';

class ScreenTransaction extends StatelessWidget {
  const ScreenTransaction({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: TransactionController.instace.transactionListNotifier,
      builder: (BuildContext ctx1, List<TransactionModel> newValue, Widget? _) {
        return ListView.separated(
          itemBuilder: (ctx2, index) {
            final data = newValue[index];

            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Slidable(
                key: Key(data.id!),
                startActionPane: ActionPane(
                  motion: ScrollMotion(),
                  children: [
                    SlidableAction(
                      label: "Delete",
                      borderRadius: BorderRadius.circular(20),
                      backgroundColor: Colors.red,
                      onPressed: (ctx) {},
                      icon: Icons.delete,
                    ),
                  ],
                ),
                child: Card(
                  color: Colors.blue[300],
                  elevation: 5,
                  child: ListTile(
                    contentPadding: EdgeInsets.all(10),
                    leading: CircleAvatar(
                      radius: 40,
                      backgroundColor: data.categoryType == CategoryType.expense
                          ? Colors.red
                          : Colors.green,
                      child: Text(
                        formatDate(data.date),
                        textAlign: TextAlign.center,
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                    title: Text(
                      'Rs ${data.amount}',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w900,
                        fontSize: 20,
                      ),
                    ),
                    subtitle: Text(
                      '${data.purpose}',
                      style: TextStyle(color: Colors.white),
                    ),
                    trailing: IconButton(
                      onPressed: () {
                        if (data.id == null) {
                          return;
                        }
                        TransactionController.instace.deleteData(data.id!);
                      },
                      icon: Icon(Icons.delete, color: Colors.redAccent[100]),
                    ),
                  ),
                ),
              ),
            );
          },
          separatorBuilder: (context, index) {
            return SizedBox(height: 10);
          },
          itemCount: newValue.length,
        );
      },
    );
  }

  String formatDate(DateTime date) {
    final _dateObj = DateFormat().add_MMMd().format(date);
    final spltDate = _dateObj.split(' ');
    return '${spltDate.last}\n ${spltDate.first}';
  }
}
