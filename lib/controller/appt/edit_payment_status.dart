import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:adminrocket/core/util.dart';
import 'package:adminrocket/model/appt/appt_hive.dart';

/// ✏️ Update status appointment
Future<void> editPaymentStatus({
  required String apptId,
  required String paymentMethod,
  required DateTime dateTime,
}) async {
  final firestore = FirebaseFirestore.instance;

  final apptRef = firestore.collection('appointments').doc(apptId);

  // update hanya field status di Firestore
  await apptRef.update({
    'paymentMethod': paymentMethod,
    'statusPayment': 'settlement',
    'datePayment': Timestamp.fromDate(dateTime)
  });

  // update juga di Hive
  final box = await Hive.openBox<ApptHive>(
    'appointments',
    encryptionCipher: HiveAesCipher(await getKey()),
  );

  final apptHive = box.get(apptId);
  if (apptHive != null) {
    final updated = apptHive.copyWith(
      statusPayment: 'settlement',
      paymentMethod: paymentMethod,
      datePayment: dateTime
    );
    await box.put(apptId, updated);
  }
}
