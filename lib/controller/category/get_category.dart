import 'package:adminrocket/core/util.dart';
import 'package:adminrocket/model/category_service/category_service.dart';
import 'package:adminrocket/model/category_service/category_service_hive.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:hive/hive.dart';

Future<List<CategoryService>> getCategory({
  required String branchId,
  final bool useCache = true
}) async {
  const metaBoxName = 'meta';
  const boxName = 'categories';

  Box metaBox;
  Box<CategoryServiceHive> box;

  // --- Step 0: Open metaBox safely ---
  try {
    metaBox = await Hive.openBox(
      metaBoxName,
      encryptionCipher: HiveAesCipher(await getKey()),
    );
  } catch (e) {
    await Hive.deleteBoxFromDisk(metaBoxName);
    metaBox = await Hive.openBox(
      metaBoxName,
      encryptionCipher: HiveAesCipher(await getKey()),
    );
  }

  // --- Step 0: Open main box safely ---
  try {
    box = await Hive.openBox<CategoryServiceHive>(
      boxName,
      encryptionCipher: HiveAesCipher(await getKey()),
    );
  } catch (e) {
    await Hive.deleteBoxFromDisk(boxName);
    box = await Hive.openBox<CategoryServiceHive>(
      boxName,
      encryptionCipher: HiveAesCipher(await getKey()),
    );
  }

  // --- Step 1: Last fetch time handling ---
  final now = DateTime.now();
  final lastFetchRaw = metaBox.get('lastFetch_categories');
  final lastFetch = lastFetchRaw != null ? DateTime.parse(lastFetchRaw) : null;
  final isExpired = lastFetch == null || now.difference(lastFetch).inHours >= 24;
  final isTtlRisk = lastFetch == null || now.difference(lastFetch).inDays > 59;

  // --- Step 2: Load cache first ---
  List<CategoryService> cached =
      box.values.map((h) => h.toCategory()).toList();

  if (useCache && cached.isNotEmpty && !isExpired) {
    return cached;
  }

  // --- Step 3: Try fetch Firestore ---
  List<CategoryService> fresh = [];
  final firestore = FirebaseFirestore.instance;

  try {
    Query<Map<String, dynamic>> query = firestore
      .collection('branches')
      .doc(branchId)
      .collection('categories');

    if (!isTtlRisk) {
      query = query.where('updatedAt', isGreaterThan: lastFetch);
    } else {
      await box.clear();
    }

    // --- Step 3: Eksekusi query ---
    final snapshot = await query.get();

    for (var doc in snapshot.docs) {
      final data = doc.data();
      final deletedAt = data['deletedAt'] as Timestamp?;

      // 👉 JIKA DATA DI-DELETE
      if (deletedAt != null) {
        await box.delete(doc.id); // hapus dari Hive
        continue;
      }

      final category = CategoryService(
        id: doc.id,
        category: data['category'],
        choose: data['choose'],
        isMandatory: data['isMandatory'],
        createdAt: (data['createdAt'] as Timestamp?)?.toDate(),
        updatedAt: (data['updatedAt'] as Timestamp?)?.toDate(),
      );

      fresh.add(category);

      final existing = box.get(doc.id);
      if (existing == null || existing.toCategory() != category) {
        await box.put(doc.id, CategoryServiceHive.fromCategory(category));
      }
    }

    await metaBox.put('lastFetch_categories', DateTime.now().toIso8601String());
    return box.values.map((h) => h.toCategory()).toList();

  } catch (_) {
    // OFFLINE FALLBACK
    return cached;
  }
}
