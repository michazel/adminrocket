import 'package:adminrocket/core/util.dart';
import 'package:adminrocket/model/area/area.dart';
import 'package:adminrocket/model/area/area_hive.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:hive_flutter/hive_flutter.dart';

Future<String> addArea({
  required String branchId,
  required Area areaData, 
}) async {
  final time = FieldValue.serverTimestamp();
  final now = DateTime.now();
  final firestore = FirebaseFirestore.instance;
  final areaId = firestore.collection('branches')
  .doc(branchId)
  .collection('areas')
  .doc().id;

  // buat batch agar atomic
  final batch = firestore.batch();

  final areaRef = firestore.collection('branches')
  .doc(branchId)
  .collection('areas')
  .doc(areaId);
  
  batch.set(areaRef, {
    'name': areaData.name,
    'desc': areaData.desc,
    'isActive': areaData.isActive,
    'allowedCategories': areaData.allowedCategories,
    'createdAt': time,
    'updatedAt': time
  });

  // commit sekali
  await batch.commit();

  final area = Area(
    id: areaId,
    name: areaData.name,
    desc: areaData.desc,
    isActive: areaData.isActive,
    allowedCategories: areaData.allowedCategories,
    createdAt: now,
    updatedAt: now
  );

  final box = await Hive.openBox<AreaHive>(
    'areas',
    encryptionCipher: HiveAesCipher(await getKey())
  );
  await box.put(areaId, AreaHive.fromArea(area));

  return areaId;
}
