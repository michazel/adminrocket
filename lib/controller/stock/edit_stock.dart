import 'package:adminrocket/model/stock/stock.dart';
import 'package:adminrocket/model/stock/stock_hive.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:adminrocket/core/util.dart';

Future<void> editStock({
  required String branchId,
  required Stock stockData,
}) async {
  final time = FieldValue.serverTimestamp();
  final now = DateTime.now();
  final firestore = FirebaseFirestore.instance;

  final stockRef = firestore.collection('branches')
  .doc(branchId)
  .collection('stocks')
  .doc(stockData.id);

  await stockRef.update({
    'name': stockData.name,
    'type': stockData.type,
    'unit': stockData.unit,
    'price': stockData.price,
    'qty': stockData.qty,
    'updatedAt': time,
  });

  // update juga di Hive
  final box = await Hive.openBox<StockHive>(
    'stocks',
    encryptionCipher: HiveAesCipher(await getKey()),
  );

  final apptHive = box.get(stockData.id);
  if (apptHive != null) {
    final updated = apptHive.copyWith(
      name: stockData.name,
      type: stockData.type,
      unit: stockData.unit,
      price: stockData.price,
      qty: stockData.qty,
      updatedAt: now
    );
    await box.put(stockData.id, updated);
  }
}
