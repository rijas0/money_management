import 'package:flutter/material.dart';
import 'package:money_mangement/db/category/category_controller.dart';
import 'package:money_mangement/db/transaction/transaction_controller.dart';
import 'package:money_mangement/models/category/category_moderl.dart';
import 'package:money_mangement/screens/add_transaction/screen_add_transaction.dart';
import 'package:money_mangement/screens/category/screen_category.dart';
import 'package:money_mangement/screens/home/widgets/HomeBottomNaviagtion.dart';
import 'package:money_mangement/screens/transaction/screen_transaction.dart';
import 'package:money_mangement/screens/widgets/category_popup.dart';

class HomeScreen extends StatefulWidget {
  HomeScreen({super.key});
  static ValueNotifier<int> selectedindex = ValueNotifier(0);
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _sceenList = [ScreenTransaction(), ScreenCategory()];

  @override
  void initState() {
    TransactionController.instace.refreshUI();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: Homebottomnaviagtion(),
      appBar: AppBar(title: Text('Money Management'), centerTitle: true),
      body: SafeArea(
        child: ValueListenableBuilder(
          valueListenable: HomeScreen.selectedindex,
          builder: (BuildContext ctx, int updateValue, Widget? _) {
            return _sceenList[updateValue];
          },
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          if (HomeScreen.selectedindex.value == 0) {
            Navigator.of(context).pushNamed(ScreenAddTransaction.routeName);
          } else {
            categoryPopup(context);
          }
        },
        child: Icon(Icons.add),
      ),
    );
  }
}
