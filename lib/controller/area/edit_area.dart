import 'package:adminrocket/core/util.dart';
import 'package:adminrocket/model/area/area.dart';
import 'package:adminrocket/model/area/area_hive.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:hive_flutter/hive_flutter.dart';

Future<void> editArea({
  required String branchId,
  required Area areaData,
}) async {
  final time = FieldValue.serverTimestamp();
  final now = DateTime.now();
  final firestore = FirebaseFirestore.instance;

  final areaRef = firestore.collection('branches')
  .doc(branchId)
  .collection('areas')
  .doc(areaData.id);

  final batch = firestore.batch();
  batch.update(
    areaRef, 
    {
      'name': areaData.name,
      'desc': areaData.desc,
      'allowedCategories': areaData.allowedCategories,
      'updatedAt': time
    }
  );
  await batch.commit();

  // update juga di Hive
  final box = await Hive.openBox<AreaHive>(
    'areas',
    encryptionCipher: HiveAesCipher(await getKey())
  );
  final area = box.get(areaData.id);

  if (area != null) {
    final updatedArea = area.copyWith(
      name: areaData.name ?? area.name,
      desc: areaData.desc ?? area.desc,
      allowedCategories: areaData.allowedCategories ?? area.allowedCategories,
      updatedAt: now
    );

    await box.put(areaData.id, updatedArea);
  }
}
