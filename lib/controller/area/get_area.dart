import 'package:adminrocket/core/util.dart';
import 'package:adminrocket/model/area/area.dart';
import 'package:adminrocket/model/area/area_hive.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:hive/hive.dart';

Future<List<Area>> getArea({
  required String branchId,
  final bool useCache = true
}) async {
  const metaBoxName = 'meta';
  const boxName = 'areas';

  Box metaBox;
  Box<AreaHive> box;

  // --- Safe open metaBox ---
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

  // --- Safe open main box ---
  try {
    box = await Hive.openBox<AreaHive>(
      boxName,
      encryptionCipher: HiveAesCipher(await getKey()),
    );
  } catch (e) {
    await Hive.deleteBoxFromDisk(boxName);
    box = await Hive.openBox<AreaHive>(
      boxName,
      encryptionCipher: HiveAesCipher(await getKey()),
    );
  }

  // --- Check expiration ---
  final now = DateTime.now();
  final lastFetchRaw = metaBox.get('lastFetch_areas');
  final lastFetch = lastFetchRaw != null ? DateTime.parse(lastFetchRaw) : null;
  final isExpired = lastFetch == null || now.difference(lastFetch).inHours >= 24;
  final isTtlRisk = lastFetch == null || now.difference(lastFetch).inDays > 59;

  // --- Step 1: Ambil cache dulu ---
  List<Area> cached = box.values.map((h) => h.toArea()).toList();

  if (useCache && cached.isNotEmpty && !isExpired) {
    return cached; // Cache valid
  }

  final firestore = FirebaseFirestore.instance;

  try {
    // --- Step 2: Fetch Firestore (Revalidate) ---
    Query<Map<String, dynamic>> query = firestore
      .collection('branches')
      .doc(branchId)
      .collection('areas');

    if (!isTtlRisk) {
      query = query.where('updatedAt', isGreaterThan: lastFetch);
    } else {
      await box.clear();
    }

    // --- Step 3: Eksekusi query ---
    final snapshot = await query.get();

    List<Area> fresh = [];

    for (var doc in snapshot.docs) {
      final data = doc.data();
      final deletedAt = data['deletedAt'] as Timestamp?;

      // 👉 JIKA DATA DI-DELETE
      if (deletedAt != null) {
        await box.delete(doc.id); // hapus dari Hive
        continue;
      }

      final area = Area(
        id: doc.id,
        name: data['name'],
        desc: data['desc'],
        isActive: data['isActive'],
        allowedCategories:
            (data['allowedCategories'] as List<dynamic>?)?.cast<String>(),
        createdAt: (data['createdAt'] as Timestamp?)?.toDate(),
        updatedAt: (data['updatedAt'] as Timestamp?)?.toDate(),
      );

      fresh.add(area);

      final existing = box.get(doc.id);
      if (existing == null || existing.toArea() != area) {
        await box.put(doc.id, AreaHive.fromArea(area));
      }
    }

    await metaBox.put('lastFetch_areas', DateTime.now().toIso8601String());
    return box.values.map((h) => h.toArea()).toList();
  } catch (_) {
    // --- Offline fallback ---
    return cached;
  }
}
