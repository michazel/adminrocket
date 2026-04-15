import 'package:adminrocket/core/util.dart';
import 'package:adminrocket/model/service/service.dart';
import 'package:adminrocket/model/service/service_hive.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:hive_flutter/hive_flutter.dart';

Future<void> editService({
  required String branchId,
  required String categoryId,
  required Service serviceData,
}) async {
  final time = FieldValue.serverTimestamp();
  final now = DateTime.now();
  final firestore = FirebaseFirestore.instance;

  final serviceRef = firestore.collection('branches')
  .doc(branchId)
  .collection('categories')
  .doc(categoryId)
  .collection('services')
  .doc(serviceData.id);

  final batch = firestore.batch();
  batch.update(serviceRef, {
    'name': serviceData.name,
    'duration': serviceData.duration,
    'point': serviceData.point,
    'isRedeem': serviceData.isRedeem,
    'isCompliment': serviceData.isCompliment,
    'price': serviceData.price,
    'updatedAt': time
  });
  await batch.commit();

  // update juga di Hive
  final box = await Hive.openBox<ServiceHive>(
    'services',
    encryptionCipher: HiveAesCipher(await getKey())
  );
  final service = box.get(serviceData.id);

  if (service != null) {
    final updatedService = service.copyWith(
      name: serviceData.name ?? service.name,
      duration: serviceData.duration ?? service.duration,
      point: serviceData.point ?? service.point,
      isRedeem: serviceData.isRedeem ?? service.isRedeem,
      isCompliment: serviceData.isCompliment ?? service.isCompliment,
      price: serviceData.price ?? service.price,
      updatedAt: now
    );

    await box.put(serviceData.id, updatedService);
  }
}
