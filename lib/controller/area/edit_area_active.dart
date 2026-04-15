import 'package:adminrocket/core/util.dart';
import 'package:adminrocket/model/area/area_hive.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:hive_flutter/hive_flutter.dart';

Future<void> editAreaActive({
  required String branchId,
  required String areaId,
  required bool isActive,
}) async {
  final time = FieldValue.serverTimestamp();
  final now = DateTime.now();
  final firestore = FirebaseFirestore.instance;

  final areaRef = firestore.collection('branches')
      .doc(branchId)
      .collection('areas')
      .doc(areaId);

  final batch = firestore.batch();
  batch.update(areaRef, {
    'isActive': isActive,
    'updatedAt': time
  });
  await batch.commit();

  // update juga di Hive
  final box = await Hive.openBox<AreaHive>(
    'areas',
    encryptionCipher: HiveAesCipher(await getKey()),
  );
  final area = box.get(areaId);

  if (area != null) {
    final updatedArea = area.copyWith(
      isActive: isActive,
      updatedAt: now,
    );
    await box.put(areaId, updatedArea);
  }
}
