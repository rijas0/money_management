import 'package:flutter/material.dart';
import 'package:money_mangement/db/category/category_controller.dart';
import 'package:money_mangement/screens/category/widgets/expense_category_card.dart';
import 'package:money_mangement/screens/category/widgets/income_category_card.dart';

class ScreenCategory extends StatefulWidget {
  ScreenCategory({super.key});
  @override
  State<ScreenCategory> createState() => _ScreenCategoryState();
}

class _ScreenCategoryState extends State<ScreenCategory>
    with SingleTickerProviderStateMixin {
  late TabController tbController;

  @override
  void initState() {
    tbController = TabController(length: 2, vsync: this);
    categoryDb().refreshUI();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TabBar(
          controller: tbController,
          tabs: [
            Tab(text: "INCOME"),
            Tab(text: 'EXPENSE'),
          ],
        ),
        Expanded(
          child: TabBarView(
            controller: tbController,
            children: [IncomeCategoryCard(), ExpenseCategoryCard()],
          ),
        ),
      ],
    );
  }
}
