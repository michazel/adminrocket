import 'package:adminrocket/core/util.dart';
import 'package:adminrocket/model/schedule/schedule.dart';
import 'package:adminrocket/model/schedule/schedule_hive.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

Future<List<Schedule>> getSchedule({
  required String branchId,
  final bool useCache = true
}) async {
  const metaBoxName = 'meta';
  const boxName = 'schedules';

  Box metaBox;
  Box<ScheduleHive> box;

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

  // --- Safe open main schedule box ---
  try {
    box = await Hive.openBox<ScheduleHive>(
      boxName,
      encryptionCipher: HiveAesCipher(await getKey()),
    );
  } catch (_) {
    await Hive.deleteBoxFromDisk(boxName);
    box = await Hive.openBox<ScheduleHive>(
      boxName,
      encryptionCipher: HiveAesCipher(await getKey()),
    );
  }

  // --- Check expiration (8 hours) ---
  final now = DateTime.now();
  final lastFetchRaw = metaBox.get('lastFetch_schedules');
  final lastFetch = lastFetchRaw != null ? DateTime.parse(lastFetchRaw) : null;
  final isExpired = lastFetch == null || now.difference(lastFetch).inHours >= 24;

  // --- Step 1: Ambil cache lebih dulu ---
  final cached = box.values.map((h) => h.toSchedule()).toList();

  if (useCache && cached.isNotEmpty && !isExpired) {
    return cached; // Cache valid
  }

  final firestore = FirebaseFirestore.instance;

  try {
    // --- Step 2: Fetch dari Firestore ---
    Query<Map<String, dynamic>> query = firestore
      .collection('branches')
      .doc(branchId)
      .collection('operasionals');

    if (lastFetch != null) {
      query = query.where('updatedAt', isGreaterThan: lastFetch);
    }

    // --- Step 3: Eksekusi query ---
    final snapshot = await query.get();
    List<Schedule> fresh = [];

    for (var doc in snapshot.docs) {
      final data = doc.data();

      final schedule = Schedule(
        day: doc.id,
        startTime: data['startTime'] as String?,
        closeTime: data['closeTime'] as String?,
        createdAt: (data['createdAt'] as Timestamp?)?.toDate(),
        updatedAt: (data['updatedAt'] as Timestamp?)?.toDate(),
      );

      fresh.add(schedule);

      final existing = box.get(doc.id);

      // update hanya jika data berubah
      if (existing == null || existing.toSchedule() != schedule) {
        await box.put(doc.id, ScheduleHive.fromSchedule(schedule));
      }
    }

    await metaBox.put('lastFetch_schedules', DateTime.now().toIso8601String());
    return box.values.map((h) => h.toSchedule()).toList();

  } catch (e) {
    // --- Offline fallback ---
    return cached;
  }
}
