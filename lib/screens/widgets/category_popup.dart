import 'package:flutter/material.dart';
import 'package:money_mangement/db/category/category_controller.dart';
import 'package:money_mangement/models/category/category_moderl.dart';

ValueNotifier<CategoryType> selectedType = ValueNotifier(CategoryType.income);
final _categoryNameController = TextEditingController();

Future<void> categoryPopup(BuildContext context) {
  return showDialog(
    context: context,
    builder: (ctx) {
      return SimpleDialog(
        title: Text("Add new category"),
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextFormField(
              controller: _categoryNameController,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                hintText: "Write category", 
              ),
            ),
          ),
          Row(
            children: [
              RadioButton(title: 'Income', type: CategoryType.income),
              RadioButton(title: 'Expense', type: CategoryType.expense),
            ],
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: ElevatedButton(
              onPressed: (){
                addCategoryData(ctx);
              },
              child: Text('Add'),
            ),
          ),
        ],
      );
    },
  );
}

Future<void> addCategoryData(BuildContext context) async {
  final _preparedData = CategoryModel(
    name: _categoryNameController.text,
    type: selectedType.value,
    id: DateTime.now().microsecondsSinceEpoch.toString(),
  );
  categoryDb().insertData(_preparedData);
  Navigator.of(context).pop();
}

class RadioButton extends StatelessWidget {
  const RadioButton({super.key, required this.title, required this.type});
  final String title;
  final CategoryType type;

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: selectedType,
      builder: (BuildContext context, CategoryType newType, Widget? _) {
        return RadioGroup(
          groupValue: newType,
          onChanged: (value) {
            if (value == null) {
              return;
            }
            selectedType.value = value;
            selectedType.notifyListeners();
          },
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Radio(value: type),
              Text(title),
            ],
          ),
        );
      },
    );
  }
}
