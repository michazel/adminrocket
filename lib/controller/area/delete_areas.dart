import 'package:adminrocket/core/util.dart';
import 'package:adminrocket/model/area/area_hive.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:hive_flutter/hive_flutter.dart';

Future<void> deleteAreas({
  required String branchId,
  required Set<String> areaIds,
}) async {
  final time = FieldValue.serverTimestamp();
  final firestore = FirebaseFirestore.instance;

  // gunakan batch untuk hapus di Firestore
  final batch = firestore.batch();

  for (final areaId in areaIds) {
    final areaRef = firestore
        .collection('branches')
        .doc(branchId)
        .collection('areas')
        .doc(areaId);

    batch.update(areaRef, {  
      'deletedAt': time,
      'updatedAt': time,
      'expiredAt': Timestamp.fromDate(DateTime.now().add(const Duration(days: 59))), 
    });
  }

  // commit batch delete di Firestore
  await batch.commit();

  // hapus di Hive
  final box = await Hive.openBox<AreaHive>(
    'areas',
    encryptionCipher: HiveAesCipher(await getKey()),
  );

  await box.deleteAll(areaIds);
}
