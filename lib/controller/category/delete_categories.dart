import 'package:adminrocket/core/util.dart';
import 'package:adminrocket/model/category_service/category_service_hive.dart';
import 'package:adminrocket/model/service/service_hive.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:hive_flutter/hive_flutter.dart';

Future<void> deleteCategories({
  required String branchId,
  required Set<String> categoryIds,
}) async {
  final firestore = FirebaseFirestore.instance;
  final time = FieldValue.serverTimestamp();
  final expiredAt = Timestamp.fromDate(DateTime.now().add(const Duration(days: 59)));

  // =============================
  // 1️⃣ SOFT DELETE CATEGORIES
  // =============================
  final categoryBatch = firestore.batch();

  for (final categoryId in categoryIds) {
    final categoryRef = firestore
        .collection('branches')
        .doc(branchId)
        .collection('categories')
        .doc(categoryId);

    categoryBatch.update(categoryRef, {
      'deletedAt': time,
      'updatedAt': time,
      'expiredAt': expiredAt,
    });
  }

  await categoryBatch.commit();

  // =============================
  // 2️⃣ HAPUS CATEGORY DI HIVE
  // =============================
  final categoryBox = await Hive.openBox<CategoryServiceHive>(
    'categories',
    encryptionCipher: HiveAesCipher(await getKey()),
  );

  await categoryBox.deleteAll(categoryIds);

  // =============================
  // 3️⃣ AMBIL SERVICE TERKAIT
  // =============================
  final serviceBox = await Hive.openBox<ServiceHive>(
    'services',
    encryptionCipher: HiveAesCipher(await getKey()),
  );

  final servicesToDelete = serviceBox.values
      .where((s) => s.categoryId != null && categoryIds.contains(s.categoryId))
      .toList();

  if (servicesToDelete.isEmpty) return;

  // =============================
  // 4️⃣ SOFT DELETE SERVICES
  // =============================
  final serviceBatch = firestore.batch();

  for (final service in servicesToDelete) {
    final serviceRef = firestore
        .collection('branches')
        .doc(branchId)
        .collection('categories')
        .doc(service.categoryId)
        .collection('services')
        .doc(service.id);

    serviceBatch.update(serviceRef, {
      'deletedAt': time,
      'updatedAt': time,
      'expiredAt': expiredAt,
    });
  }

  await serviceBatch.commit();

  final serviceIds = servicesToDelete.map((s) => s.id).toList();
  await serviceBox.deleteAll(serviceIds);
}
