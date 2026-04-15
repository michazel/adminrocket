import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:adminrocket/core/util.dart';
import 'package:adminrocket/model/car/car.dart';
import 'package:adminrocket/model/car/car_hive.dart';

Future<List<Car>> getAllCars({final bool useCache = true}) async {
  const metaBoxName = 'meta';
  const boxName = 'cars';

  Box metaBox;
  Box<CarHive> box;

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

  // --- Safe open main box ---
  try {
    box = await Hive.openBox<CarHive>(
      boxName,
      encryptionCipher: HiveAesCipher(await getKey()),
    );
  } catch (_) {
    await Hive.deleteBoxFromDisk(boxName);
    box = await Hive.openBox<CarHive>(
      boxName,
      encryptionCipher: HiveAesCipher(await getKey()),
    );
  }

  // --- Check expiration ---
  final now = DateTime.now();
  final lastFetchRaw = metaBox.get('lastFetch_cars');
  final lastFetch = lastFetchRaw != null ? DateTime.parse(lastFetchRaw) : null;
  final isExpired = lastFetch == null || now.difference(lastFetch).inHours >= 8;
  final isTtlRisk = lastFetch == null || now.difference(lastFetch).inDays > 59;

  // --- Step 1: Ambil cache ---
  List<Car> cached = box.values.map((h) => h.toCar()).toList();

  if (useCache && cached.isNotEmpty && !isExpired) {
    return cached; // Cache still valid
  }

  final firestore = FirebaseFirestore.instance;

  try {
    // 🔵 STEP C: Query Firestore delta
    Query<Map<String, dynamic>> query =
        firestore.collection('cars');

    if (!isTtlRisk) {
      query = query.where('updatedAt', isGreaterThan: lastFetch);
    } else {
      await box.clear();
    }

    final snapshot = await query.get();
    final fresh = <Car>[];

    for (final doc in snapshot.docs) {
      final data = doc.data();
      final deletedAt = data['deletedAt'] as Timestamp?;

      // 👉 JIKA DATA DI-DELETE
      if (deletedAt != null) {
        await box.delete(doc.id); // hapus dari Hive
        continue;
      }

      final car = Car(
        id: doc.id,
        userId: data['userId'],
        plate: data['plate'],
        brand: data['brand'],
        color: data['color'],
        size: data['size'],
        createdAt: (data['createdAt'] as Timestamp?)?.toDate(),
        updatedAt: (data['updatedAt'] as Timestamp?)?.toDate(),
      );

      fresh.add(car);

      await box.put(doc.id, CarHive.fromCar(car));
    }

    // 🔵 STEP E: Update lastFetch
    await metaBox.put('lastFetch_cars', DateTime.now().toIso8601String());

    return box.values.map((h) => h.toCar()).toList();

  } catch (_) {
    // offline mode fallback
    return cached;
  }
}

