import 'package:adminrocket/core/util.dart';
import 'package:adminrocket/model/service/service_hive.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:hive_flutter/hive_flutter.dart';

Future<void> deleteServices({
  required String branchId,
  required Set<String> servicesIds,
}) async {
  final time = FieldValue.serverTimestamp();
  final firestore = FirebaseFirestore.instance;
  final batch = firestore.batch();

  // ambil semua categoryId dari Firestore
  final categoriesSnap = await firestore
      .collection('branches')
      .doc(branchId)
      .collection('categories')
      .get();

  for (final catDoc in categoriesSnap.docs) {
    final categoryId = catDoc.id;

    for (final serviceId in servicesIds) {
      if (serviceId.isEmpty) continue; // skip kalau kosong

      final serviceRef = firestore
          .collection('branches')
          .doc(branchId)
          .collection('categories')
          .doc(categoryId)
          .collection('services')
          .doc(serviceId);

      batch.update(serviceRef, {  
        'deletedAt': time,
        'updatedAt': time,
        'expiredAt': Timestamp.fromDate(DateTime.now().add(const Duration(days: 59))), 
      });
    }
  }

  // commit batch delete di Firestore
  await batch.commit();

  // hapus di Hive
  final box = await Hive.openBox<ServiceHive>(
    'services',
    encryptionCipher: HiveAesCipher(await getKey()),
  );

  await box.deleteAll(servicesIds); 
}
