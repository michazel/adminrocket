import 'package:adminrocket/core/util.dart';
import 'package:adminrocket/model/user/user.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:hive/hive.dart';
import 'package:adminrocket/model/user/user_hive.dart';

Future<void> editUserPoint({
  required User userData,
  required String branchId,
  required int pointDelta,
}) async {
  final time = FieldValue.serverTimestamp();
  final now = DateTime.now();
  final firestore = FirebaseFirestore.instance;

  final memberRef = firestore
      .collection('branches')
      .doc(branchId)
      .collection('members')
      .doc(userData.id ?? userData.phone);

  final batch = firestore.batch();

  batch.update(memberRef, {
    'point': FieldValue.increment(pointDelta),
    'updatedAt': time
  });

  // commit batch
  await batch.commit();

  // 3. Update juga di Hive
  final box = await Hive.openBox<UserHive>(
    'users',
    encryptionCipher: HiveAesCipher(await getKey())
  );
  final user = box.get(userData.keycloakId ?? userData.phone);

  if (user != null) {
    final updatedUser = user.copyWith(
      point: (user.point ?? 0) + pointDelta,
      updatedAt: now
    );

    await box.put(userData.keycloakId ?? userData.phone, updatedUser);
  }
}
