import 'package:adminrocket/core/util.dart';
import 'package:adminrocket/model/service/service.dart';
import 'package:adminrocket/model/service/service_hive.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:hive_flutter/hive_flutter.dart';

Future<String> addService({
  required String branchId,
  required String categoryId,
  required Service serviceData, 
}) async {
  final time = FieldValue.serverTimestamp();
  final now = DateTime.now();
  final firestore = FirebaseFirestore.instance;
  final serviceId = firestore.collection('branches')
  .doc(branchId,)
  .collection('categories')
  .doc(categoryId)
  .collection('services')
  .doc().id;

  // buat batch agar atomic
  final batch = firestore.batch();

  final serviceRef = firestore.collection('branches')
  .doc(branchId,)
  .collection('categories')
  .doc(categoryId)
  .collection('services')
  .doc(serviceId);
  
  batch.set(serviceRef, {
    'name': serviceData.name,
    'duration': serviceData.duration,
    'point': serviceData.point,
    'isRedeem': serviceData.isRedeem,
    'isCompliment': serviceData.isCompliment,
    'price': serviceData.price,
    'categoryId': categoryId,
    'createdAt': time,
    'updatedAt': time,
  });

  // commit sekali
  await batch.commit();

  final service = Service(
    id: serviceId,
    categoryId: categoryId,
    name: serviceData.name,
    duration: serviceData.duration,
    point: serviceData.point,
    isRedeem: serviceData.isRedeem,
    isCompliment: serviceData.isCompliment,
    price: serviceData.price,
    createdAt: now,
    updatedAt: now,
  );

  final box = await Hive.openBox<ServiceHive>(
    'services',
    encryptionCipher: HiveAesCipher(await getKey())
  );
  await box.put(serviceId, ServiceHive.fromService(service));

  return serviceId;
}
