import 'package:adminrocket/core/util.dart';
import 'package:adminrocket/model/user/user.dart';
import 'package:adminrocket/model/user/user_hive.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:hive_flutter/hive_flutter.dart';

Future<void> addUser({
  required User userData,
  required String branchId,
}) async {
  final time = FieldValue.serverTimestamp();
  final now = DateTime.now();
  final firestore = FirebaseFirestore.instance;

  // 🔹 batch Firestore
  final batch = firestore.batch();

  final userRef = firestore.collection('users').doc(userData.phone);
  batch.set(userRef, {
    'name': userData.name,
    'email': userData.email,
    'createdAt': time,
    'updatedAt': time,
  });

  final memberRef = firestore
      .collection('branches')
      .doc(branchId)
      .collection('members')
      .doc(userData.phone);

  batch.set(memberRef, {
    'keycloakId': userData.keycloakId,
    'name': userData.name,
    'email': userData.email,
    'phone': userData.phone,
    'point': userData.point,
    'pictureUrl': userData.pictureUrl,
    'createdAt': time,
    'updatedAt': time,
    'role': 'user',
  });

  // commit Firestore
  await batch.commit();

  final user = User(
    id: userData.phone,
    keycloakId: userData.keycloakId,
    name: userData.name,
    email: userData.email,
    phone: userData.phone,
    point: userData.point,
    pictureUrl: userData.pictureUrl,
    createdAt: now,
    updatedAt: now
  );

  final box = await Hive.openBox<UserHive>(
    'users',
    encryptionCipher: HiveAesCipher(await getKey())
  );
  await box.put(userData.phone, UserHive.fromUser(user));
}
