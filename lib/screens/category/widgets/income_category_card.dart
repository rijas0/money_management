import 'package:flutter/material.dart';
import 'package:money_mangement/db/category/category_controller.dart';

class IncomeCategoryCard extends StatelessWidget {
  const IncomeCategoryCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: ValueListenableBuilder(
        valueListenable: categoryDb().incomeListNotifier,
        builder: (context, newValue, child) {
          return ListView.separated(
            itemBuilder: (context, index) {
              final categoryData = newValue[index];
              return Card(
                elevation: 5,
                child: ListTile(
                  title: Text(categoryData.name),
                  trailing: IconButton(
                    onPressed: () {
                      if(categoryData.id ==null){
                        return;
                      }
                      categoryDb().deleteData(categoryData.id!);
                    },
                    icon: Icon(Icons.delete),
                  ),
                ),
              );
            },
            separatorBuilder: (context, index) {
              return SizedBox(height: 10);
            },
            itemCount: categoryDb().incomeListNotifier.value.length,
          );
        },
      ),
    );
  }
}
