import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:adminrocket/core/app_exception/app_exception.dart';
import 'package:adminrocket/core/util.dart';
import 'package:adminrocket/model/car/car.dart';
import 'package:adminrocket/model/car/car_hive.dart';

Future<String> addCar({
  required String userId,
  required Car carData, 
}) async {
  final time = FieldValue.serverTimestamp();
  final now = DateTime.now();
  final firestore = FirebaseFirestore.instance;

  final existing = await firestore
      .collection('cars')
      .where('plate', isEqualTo: carData.plate)
      .get();

  if (existing.docs.isNotEmpty) {
    throw ValidationException('Plat nomor ${carData.plate} sudah terdaftar');
  }

  // buat batch agar atomic
  final batch = firestore.batch();

  final userRef = firestore.collection('cars').doc(carData.id);
  batch.set(userRef, {
    'userId': userId,
    'plate': carData.plate,
    'brand': carData.brand,
    'color': carData.color,
    'size': carData.size,
    'createdAt': time,
    'updatedAt': time,
  });

  // commit sekali
  await batch.commit();

  final car = Car(
    id: carData.id,
    userId: userId,
    plate: carData.plate,
    brand: carData.brand,
    color: carData.color,
    size: carData.size,
    createdAt: now,
    updatedAt: now,
  );

  final box = await Hive.openBox<CarHive>(
    'cars',
    encryptionCipher: HiveAesCipher(await getKey())
  );
  await box.put(carData.id, CarHive.fromCar(car));

  return carData.id!;
}
