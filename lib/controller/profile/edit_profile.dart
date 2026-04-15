import 'package:adminrocket/core/util.dart';
import 'package:adminrocket/model/user/user.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:hive/hive.dart';
import 'package:adminrocket/model/user/user_hive.dart';

Future<void> editProfile({
  required User userData,
  required String branchId
}) async {
  final time = FieldValue.serverTimestamp();
  final now = DateTime.now();
  final firestore = FirebaseFirestore.instance;

  final userRef = firestore.collection('users').doc(userData.id);
  final memberRef = firestore
      .collection('branches')
      .doc(branchId)
      .collection('members')
      .doc(userData.id);

  final batch = firestore.batch();

  // 1. Update di /users/{userData.id}
  batch.update(userRef, {
    'name': userData.name,
    'phone': userData.phone,
    'updatedAt': time,
  });

  // 2. Update di /branches/{branchId}/members/{userData.id}
  final memberData = <String, dynamic>{};
  if (userData.name != null) memberData['name'] = userData.name;
  if (userData.phone != null) memberData['phone'] = userData.phone;

  if (memberData.isNotEmpty) {
    batch.update(memberRef, memberData);
  }

  // commit batch
  await batch.commit();

  // 3. Update juga di Hive
  final box = await Hive.openBox<UserHive>(
    'user',
    encryptionCipher: HiveAesCipher(await getKey())
  );
  final user = box.get(userData.keycloakId ?? userData.phone);

  if (user != null) {
    final updatedUser = user.copyWith(
      name: userData.name ?? user.name,
      phone: userData.phone ?? user.phone,
      updatedAt: now
    );

    await box.put(userData.keycloakId ?? userData.phone, updatedUser);
  }
}
