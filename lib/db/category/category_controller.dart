import 'package:flutter/material.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:money_mangement/models/category/category_moderl.dart';

// ignore: constant_identifier_names
const CATEGORY_DB_NAME = 'category_db';


abstract class CategoryDatabase {
  Future<List<CategoryModel>> getCategoryData();
  Future<void> insertData(CategoryModel ctgData);
  Future<void> deleteData(String categoryId);
}

// ignore: camel_case_types
class categoryDb implements CategoryDatabase {
  ValueNotifier<List<CategoryModel>> incomeListNotifier = ValueNotifier([]);
  ValueNotifier<List<CategoryModel>> expenseListNotifier = ValueNotifier([]);

  categoryDb._internal();
  static categoryDb instance = categoryDb._internal();

  factory categoryDb(){
    return instance;
  }

  @override
  Future<List<CategoryModel>> getCategoryData() async {
    final dbInstance = await Hive.openBox<CategoryModel>(CATEGORY_DB_NAME);
    return dbInstance.values.toList();
  }

  @override
  Future<void> insertData(CategoryModel ctgData) async {
    final dbInstance = await Hive.openBox<CategoryModel>(CATEGORY_DB_NAME);
    await dbInstance.put(ctgData.id,ctgData);
    refreshUI();
  }

  Future<void> refreshUI() async {
    final resultData = await getCategoryData();
    incomeListNotifier.value.clear();
    expenseListNotifier.value.clear();
    Future.forEach(resultData, (CategoryModel model) {
      if (model.type == CategoryType.income) {
        incomeListNotifier.value.add(model);
        incomeListNotifier.notifyListeners();
      } else {
        expenseListNotifier.value.add(model);
        expenseListNotifier.notifyListeners();
      }
    });
  }
  
  @override
  Future <void> deleteData(String categoryId)async{
     final dbInstance = await Hive.openBox<CategoryModel>(CATEGORY_DB_NAME);
     await dbInstance.delete(categoryId);
     refreshUI();
  }
}
