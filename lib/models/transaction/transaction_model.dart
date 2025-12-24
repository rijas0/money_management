
import 'package:hive_flutter/adapters.dart';
import 'package:money_mangement/models/category/category_moderl.dart';

part 'transaction_model.g.dart';

@HiveType(typeId: 3)
class TransactionModel {

  @HiveField(0)
  final String purpose;

  @HiveField(1)
  final double amount;

  @HiveField(2)
  final DateTime date;

  @HiveField(3)
  final CategoryType categoryType;

  @HiveField(4)
  final CategoryModel categoryName;

  @HiveField(5)
  String? id;

  TransactionModel({required this.purpose, required this.amount, required this.date, required this.categoryType, required this.categoryName}){
    id = DateTime.now().microsecondsSinceEpoch.toString();
  }
}