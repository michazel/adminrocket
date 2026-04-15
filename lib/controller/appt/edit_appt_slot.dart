import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:adminrocket/core/util.dart';
import 'package:adminrocket/model/appt/appt_hive.dart';

/// ✏️ Update jadwal (slotKeys) appointment
Future<void> editApptSlot({
  required String apptId,
  required List<String> slotKeys,
}) async {
  final firestore = FirebaseFirestore.instance;

  final apptRef = firestore.collection('appointments').doc(apptId);

  // update hanya field slotKeys di Firestore
  await apptRef.update({
    'slotKeys': slotKeys,
    'updatedAt': FieldValue.serverTimestamp(),
  });

  // update juga di Hive
  final box = await Hive.openBox<ApptHive>(
    'appointments',
    encryptionCipher: HiveAesCipher(await getKey()),
  );

  final apptHive = box.get(apptId);
  if (apptHive != null) {
    final updated = apptHive.copyWith(slotKeys: slotKeys);
    await box.put(apptId, updated);
  }
}
