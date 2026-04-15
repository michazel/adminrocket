import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:adminrocket/core/util.dart';
import 'package:adminrocket/model/appt/appt.dart';
import 'package:adminrocket/model/appt/appt_hive.dart';

Future<String> addAppt({
  required Appt apptData,
}) async {
  final firestore = FirebaseFirestore.instance;
  final apptId = firestore.collection('appointments').doc().id;

  final batch = firestore.batch();
  final apptRef = firestore.collection('appointments').doc(apptId);

  batch.set(apptRef, {
    'id': apptId,
    'branchId': apptData.branchId,
    'user': {
      'userId': apptData.user?.id,
      'name': apptData.user?.name,
    },
    'slotKeys': apptData.slotKeys,
    'statusAppt': apptData.statusAppt ?? 'Dalam Process',
    'statusPayment': apptData.statusPayment ?? 'pending',
    'services': apptData.services?.map((s) => {
          'id': s.id,
          'name': s.name,
          'duration': s.duration,
          'price': s.price,
        }).toList(),
    'areas': apptData.areas?.map((a) => {
          'id': a.id,
          'name': a.name,
        }).toList(),
    'car': apptData.car != null
        ? {
            'id': apptData.car!.id,
            'brand': apptData.car!.brand,
            'plate': apptData.car!.plate,
            'size': apptData.car!.size,
            'color': apptData.car!.color
          }
        : null,
    'shift': apptData.shift,
    'paymentMethod': apptData.paymentMethod,
    'paymentName': apptData.paymentName,
    'redeem': apptData.redeem,
    'compliment': apptData.compliment,
    'totalPrice': apptData.totalPrice,
    'getPoint': apptData.getPoint,
    'usedPoint': apptData.usedPoint,
    'note': apptData.note,
    'createdAt': FieldValue.serverTimestamp(),
  });

  await batch.commit();

  // Simpan ke Hive
  final box = await Hive.openBox<ApptHive>(
    'appointments',
    encryptionCipher: HiveAesCipher(await getKey()),
  );

  await box.put(apptId, ApptHive.fromAppt(apptData.copyWith(
    id: apptId,
    createdAt: DateTime.now()
  )));

  return apptId;
}
