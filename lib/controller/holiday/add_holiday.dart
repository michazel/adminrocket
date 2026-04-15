import 'package:adminrocket/core/util.dart';
import 'package:adminrocket/model/holiday/holiday.dart';
import 'package:adminrocket/model/holiday/holiday_hive.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:hive_flutter/hive_flutter.dart';

Future<String> addHoliday({
  required String branchId,
  required Holiday holidayData, 
}) async {
  final time = FieldValue.serverTimestamp();
  final now = DateTime.now();
  final firestore = FirebaseFirestore.instance;
  final holidayId = firestore.collection('branches')
  .doc(branchId)
  .collection('holidays')
  .doc().id;

  // buat batch agar atomic
  final batch = firestore.batch();

  final holidayRef = firestore.collection('branches')
  .doc(branchId)
  .collection('holidays')
  .doc(holidayId);
  
  batch.set(holidayRef, {
    'title': holidayData.title,
    'desc': holidayData.desc,
    'dateFrom': holidayData.dateFrom,
    'dateUntil': holidayData.dateUntil,
    'timeFrom': holidayData.timeFrom,
    'timeUntil': holidayData.timeUntil,
    'createdAt': time,
    'updatedAt': time,
  });

  // commit sekali
  await batch.commit();

  final holiday = Holiday(
    id: holidayId,
    title: holidayData.title,
    desc: holidayData.desc,
    dateFrom: holidayData.dateFrom,
    dateUntil: holidayData.dateUntil,
    timeFrom: holidayData.timeFrom,
    timeUntil: holidayData.timeUntil,
    createdAt: now,
    updatedAt: now
  );

  final box = await Hive.openBox<HolidayHive>(
    'holidays',
    encryptionCipher: HiveAesCipher(await getKey())
  );
  await box.put(holidayId, HolidayHive.fromHoliday(holiday));

  return holidayId;
}
