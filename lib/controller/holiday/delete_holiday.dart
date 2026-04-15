import 'package:adminrocket/core/util.dart';
import 'package:adminrocket/model/holiday/holiday_hive.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:hive_flutter/hive_flutter.dart';

Future<void> deleteHolidays({
  required String branchId,
  required Set<String> holidayIds,
}) async {
  final time = FieldValue.serverTimestamp();
  final firestore = FirebaseFirestore.instance;

  // gunakan batch untuk hapus di Firestore
  final batch = firestore.batch();

  for (final holidayId in holidayIds) {
    final holidayRef = firestore
        .collection('branches')
        .doc(branchId)
        .collection('holidays')
        .doc(holidayId);

    batch.update(holidayRef, {  
      'deletedAt': time,
      'updatedAt': time,
      'expiredAt': Timestamp.fromDate(DateTime.now().add(const Duration(days: 59))), 
    });
  }

  // commit batch delete di Firestore
  await batch.commit();

  // hapus di Hive
  final box = await Hive.openBox<HolidayHive>(
    'holidays',
    encryptionCipher: HiveAesCipher(await getKey()),
  );

  await box.deleteAll(holidayIds);
}
