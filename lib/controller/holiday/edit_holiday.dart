import 'package:adminrocket/core/util.dart';
import 'package:adminrocket/model/holiday/holiday.dart';
import 'package:adminrocket/model/holiday/holiday_hive.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:hive_flutter/hive_flutter.dart';

Future<void> editHoliday({
  required String branchId,
  required Holiday holidayData,
}) async {
  final time = FieldValue.serverTimestamp();
  final now = DateTime.now();
  final firestore = FirebaseFirestore.instance;

  final holidayRef = firestore.collection('branches')
  .doc(branchId)
  .collection('holidays')
  .doc(holidayData.id);

  final batch = firestore.batch();
  batch.update(holidayRef, {
    'title': holidayData.title,
    'desc': holidayData.desc,
    'dateFrom': holidayData.dateFrom,
    'dateUntil': holidayData.dateUntil,
    'timeFrom': holidayData.timeFrom,
    'timeUntil': holidayData.timeUntil,
    'updatedAt': time
  });
  await batch.commit();

  // update juga di Hive
  final box = await Hive.openBox<HolidayHive>(
    'holidays',
    encryptionCipher: HiveAesCipher(await getKey())
  );
  final holiday = box.get(holidayData.id);

  if (holiday != null) {
    final updatedHoliday = holiday.copyWith(
      title: holidayData.title ?? holiday.title,
      desc: holidayData.desc ?? holiday.desc,
      dateFrom: holidayData.dateFrom ?? holiday.dateFrom,
      dateUntil: holidayData.dateUntil ?? holiday.dateUntil,
      timeFrom: holidayData.timeFrom ?? holiday.timeFrom,
      timeUntil: holidayData.timeUntil ?? holiday.timeUntil,
      updatedAt: now
    );

    await box.put(holidayData.id, updatedHoliday);
  }
}
