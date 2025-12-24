

import 'package:flutter/cupertino.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:money_mangement/models/transaction/transaction_model.dart';

const DATABASE_BOX_NAME = 'transaction-db';

abstract class TransactionDatbase{
  Future<void> addTransactionData(TransactionModel tm);
  Future <void> getTransactionData();
  Future <void> refreshUI();
  Future <void> deleteData(String id);
}

class TransactionController implements TransactionDatbase {

 ValueNotifier<List<TransactionModel>> transactionListNotifier = ValueNotifier([]);

TransactionController._internal();
static final instace = TransactionController._internal();

factory TransactionController(){
  return instace;
}
  @override
  Future<void> addTransactionData(TransactionModel tm)async {
    final _dbBox = await Hive.openBox<TransactionModel>(DATABASE_BOX_NAME);
    await _dbBox.put(tm.id, tm);
    refreshUI();
  }

  @override
  Future<List<TransactionModel>> getTransactionData() async{
   final dbBox = await Hive.openBox<TransactionModel>(DATABASE_BOX_NAME);
   return dbBox.values.toList();
  }
  
  @override
  Future<void> refreshUI() async{
    transactionListNotifier.value.clear();
    final resultData = await getTransactionData();
    resultData.sort((first,second)=>second.date.compareTo(first.date));
    transactionListNotifier.value.addAll(resultData);
    transactionListNotifier.notifyListeners();
  }
  
  @override
  Future<void> deleteData(String id) async{
    final dbBox = await Hive.openBox<TransactionModel>(DATABASE_BOX_NAME);
    await dbBox.delete(id);
    refreshUI();
  }


}