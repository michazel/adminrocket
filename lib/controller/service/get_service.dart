import 'package:adminrocket/core/util.dart';
import 'package:adminrocket/model/category_service/category_service_hive.dart';
import 'package:adminrocket/model/service/service.dart';
import 'package:adminrocket/model/service/service_hive.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:hive/hive.dart';

Future<List<Service>> getService({
  required String branchId,
  final bool useCache = true
}) async {
  const metaBoxName = 'meta';
  const boxName = 'services';

  Box metaBox;
  Box<ServiceHive> serviceBox;

  // --- Safe open meta box ---
  try {
    metaBox = await Hive.openBox(
      metaBoxName,
      encryptionCipher: HiveAesCipher(await getKey()),
    );
  } catch (_) {
    await Hive.deleteBoxFromDisk(metaBoxName);
    metaBox = await Hive.openBox(
      metaBoxName,
      encryptionCipher: HiveAesCipher(await getKey()),
    );
  }

  // --- Safe open service box ---
  try {
    serviceBox = await Hive.openBox<ServiceHive>(
      boxName,
      encryptionCipher: HiveAesCipher(await getKey()),
    );
  } catch (_) {
    await Hive.deleteBoxFromDisk(boxName);
    serviceBox = await Hive.openBox<ServiceHive>(
      boxName,
      encryptionCipher: HiveAesCipher(await getKey()),
    );
  }

  // --- Ambil box categories (tidak perlu meta/check validity) ---
  final categoryBox = await Hive.openBox<CategoryServiceHive>(
    'categories',
    encryptionCipher: HiveAesCipher(await getKey()),
  );

  // Ambil semua categoryId yang valid
  final effectiveCategoryIds =
      categoryBox.values.map((c) => c.id).whereType<String>().toSet();

  // Jika tidak ada kategori → otomatis tidak ada service
  if (effectiveCategoryIds.isEmpty) {
    return [];
  }

  // --- Check expiration (8 jam) ---
  final now = DateTime.now();
  final lastFetchRaw = metaBox.get('lastFetch_services');
  final lastFetch = lastFetchRaw != null ? DateTime.parse(lastFetchRaw) : null;
  final isExpired = lastFetch == null || now.difference(lastFetch).inHours >= 24;
  final isTtlRisk = lastFetch == null || now.difference(lastFetch).inDays > 59;

  // --- Step 1: Ambil cache terlebih dahulu ---
  final cached = serviceBox.values.map((h) => h.toService()).toList();

  if (useCache && cached.isNotEmpty && !isExpired) {
    return cached;
  }

  final firestore = FirebaseFirestore.instance;

  if (isTtlRisk) {
    await serviceBox.clear();
  }

  try {
    // --- Step 2: Fetch semua kategori paralel ---
    final futures = effectiveCategoryIds.map((catId) {
      Query<Map<String, dynamic>> query = firestore
        .collection('branches')
        .doc(branchId)
        .collection('categories')
        .doc(catId)
        .collection('services');

      if (!isTtlRisk) {
        query = query.where('updatedAt', isGreaterThan: lastFetch);
      }

      // --- Step 3: Eksekusi query ---
      final snapshot = query.get();
      return snapshot;
    }).toList();

    final snapshots = await Future.wait(futures);

    List<Service> fresh = [];

    for (var snapshot in snapshots) {
      for (var doc in snapshot.docs) {
        final data = doc.data();
        final deletedAt = data['deletedAt'] as Timestamp?;

        // 👉 JIKA DATA DI-DELETE
        if (deletedAt != null) {
          await serviceBox.delete(doc.id); // hapus dari Hive
          continue;
        }

        final service = Service(
          id: doc.id,
          categoryId: data['categoryId'] as String?,
          name: data['name'] as String?,
          duration: data['duration'] as int?,
          point: data['point'] as int?,
          isCompliment: data['isCompliment'] as bool?,
          isRedeem: data['isRedeem'] as bool?,
          price: data['price'] != null
              ? Map<String, int>.from(data['price'] as Map)
              : {},
          createdAt: (data['createdAt'] as Timestamp?)?.toDate(),
          updatedAt: (data['updatedAt'] as Timestamp?)?.toDate(),
        );

        fresh.add(service);

        final existing = serviceBox.get(doc.id);
        if (existing == null || existing.toService() != service) {
          await serviceBox.put(doc.id, ServiceHive.fromService(service));
        }
      }
    }

    await metaBox.put('lastFetch_services', DateTime.now().toIso8601String());
    return serviceBox.values.map((h) => h.toService()).toList();

  } catch (_) {
    // --- Offline fallback ---
    return cached;
  }
}
