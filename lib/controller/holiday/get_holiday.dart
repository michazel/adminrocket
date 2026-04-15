import 'package:adminrocket/core/util.dart';
import 'package:adminrocket/model/holiday/holiday.dart';
import 'package:adminrocket/model/holiday/holiday_hive.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

Future<List<Holiday>> getHoliday({
  required String branchId,
  final bool useCache = true
}) async {
  const metaBoxName = 'meta';
  const boxName = 'holidays';

  Box metaBox;
  Box<HolidayHive> box;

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

  // --- Safe open holiday box ---
  try {
    box = await Hive.openBox<HolidayHive>(
      boxName,
      encryptionCipher: HiveAesCipher(await getKey()),
    );
  } catch (_) {
    await Hive.deleteBoxFromDisk(boxName);
    box = await Hive.openBox<HolidayHive>(
      boxName,
      encryptionCipher: HiveAesCipher(await getKey()),
    );
  }

  // --- Check expiration (8 hours) ---
  final now = DateTime.now();
  final lastFetchRaw = metaBox.get('lastFetch_holidays');
  final lastFetch = lastFetchRaw != null ? DateTime.parse(lastFetchRaw) : null;
  final isExpired = lastFetch == null || now.difference(lastFetch).inHours >= 24;
  final isTtlRisk = lastFetch == null || now.difference(lastFetch).inDays > 59;

  // --- Step 1: Ambil cache dulu ---
  final cached = box.values.map((h) => h.toHoliday()).toList();

  if (useCache && cached.isNotEmpty && !isExpired) {
    return cached;
  }

  final firestore = FirebaseFirestore.instance;

  try {
    // --- Step 2: Fetch Firestore ---
    Query<Map<String, dynamic>> query = firestore
      .collection('branches')
      .doc(branchId)
      .collection('holidays');

    if (!isTtlRisk) {
      query = query.where('updatedAt', isGreaterThan: lastFetch);
    } else {
      await box.clear();
    }

    // --- Step 3: Eksekusi query ---
    final snapshot = await query.get();
    List<Holiday> fresh = [];

    for (final doc in snapshot.docs) {
      final data = doc.data();
      final deletedAt = data['deletedAt'] as Timestamp?;

      // 👉 JIKA DATA DI-DELETE
      if (deletedAt != null) {
        await box.delete(doc.id); // hapus dari Hive
        continue;
      }

      final holiday = Holiday(
        id: doc.id,
        title: data['title'] as String?,
        desc: data['desc'] as String?,
        dateFrom: (data['dateFrom'] as Timestamp?)?.toDate(),
        dateUntil: (data['dateUntil'] as Timestamp?)?.toDate(),
        timeFrom: (data['timeFrom'] as Timestamp?)?.toDate(),
        timeUntil: (data['timeUntil'] as Timestamp?)?.toDate(),
        createdAt: (data['createdAt'] as Timestamp?)?.toDate(),
        updatedAt: (data['updatedAt'] as Timestamp?)?.toDate(),
      );

      fresh.add(holiday);

      final existing = box.get(doc.id);

      // update hanya jika data baru berbeda
      if (existing == null || existing.toHoliday() != holiday) {
        await box.put(doc.id, HolidayHive.fromHoliday(holiday));
      }
    }

    // simpan waktu fetch
    await metaBox.put('lastFetch_holidays', DateTime.now().toIso8601String());

    return box.values.map((h) => h.toHoliday()).toList();

  } catch (e) {
    // --- Offline mode: kembalikan cache ---
    return cached;
  }
}
