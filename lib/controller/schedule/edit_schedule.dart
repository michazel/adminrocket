import 'package:adminrocket/core/util.dart';
import 'package:adminrocket/model/schedule/schedule.dart';
import 'package:adminrocket/model/schedule/schedule_hive.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:hive_flutter/hive_flutter.dart';

Future<void> editSchedule({
  required String branchId,
  required Schedule scheduleData,
}) async {
  final time = FieldValue.serverTimestamp();
  final now = DateTime.now();
  final firestore = FirebaseFirestore.instance;
  final box = await Hive.openBox<ScheduleHive>(
    'schedules',
    encryptionCipher: HiveAesCipher(await getKey())
  );
  final schedule = box.get(scheduleData.day);

  // 1️⃣ Update ke Firestore
  await firestore
      .collection('branches')
      .doc(branchId)
      .collection('operasionals')
      .doc(scheduleData.day) // docId = nama hari
      .update({
    'startTime': scheduleData.startTime,
    'closeTime': scheduleData.closeTime,
    'updatedAt': time
  });

  if(schedule != null) {
    final updatedSchedule = schedule.copyWith(
      day: scheduleData.day ?? schedule.day,
      startTime: scheduleData.startTime ?? schedule.startTime,
      closeTime: scheduleData.closeTime ?? schedule.closeTime,
      updatedAt: now
    );

    await box.put(scheduleData.day, updatedSchedule);
  }
}
