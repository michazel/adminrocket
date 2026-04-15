import 'package:adminrocket/core/util.dart';
import 'package:adminrocket/model/stock/stock.dart';
import 'package:adminrocket/model/stock/stock_hive.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:hive_flutter/hive_flutter.dart';

Future<String> addStock({
  required String branchId,
  required Stock stockData, 
}) async {
  final time = FieldValue.serverTimestamp();
  final now = DateTime.now();
  final firestore = FirebaseFirestore.instance;
  final stockId = firestore.collection('branches')
  .doc(branchId)
  .collection('stocks')
  .doc().id;

  // buat batch agar atomic
  final batch = firestore.batch();

  final stockRef = firestore.collection('branches')
  .doc(branchId)
  .collection('stocks')
  .doc(stockId);
  
  batch.set(stockRef, {
    'name': stockData.name,
    'price': stockData.price,
    'qty': stockData.qty,
    'type': stockData.type,
    'unit': stockData.unit,
    'createdAt': time,
    'updatedAt': time,
  });

  // commit sekali
  await batch.commit();

  final stock = Stock(
    id: stockId,
    name: stockData.name,
    price: stockData.price,
    qty: stockData.qty,
    type: stockData.type,
    unit: stockData.unit,
    createdAt: now,
    updatedAt: now,
  );

  final box = await Hive.openBox<StockHive>(
    'stocks',
    encryptionCipher: HiveAesCipher(await getKey())
  );
  await box.put(stockId, StockHive.fromStock(stock));

  return stockId;
}
