import 'package:adminrocket/core/util.dart';
import 'package:adminrocket/model/user/user.dart';
import 'package:adminrocket/model/user/user_hive.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart' as fb;
import 'package:hive_flutter/hive_flutter.dart';

Future<void> registerUser({
  required User userData,
  required String branchId,
}) async {
  final time = FieldValue.serverTimestamp();
  final now = DateTime.now();
  final firestore = FirebaseFirestore.instance;
  final auth = fb.FirebaseAuth.instance;
  final currentUser = auth.currentUser;
  if (currentUser == null) {
    throw Exception('User belum login');
  }

  final userId = currentUser.uid;

  // 🔹 batch Firestore
  final batch = firestore.batch();

  final userRef = firestore.collection('users').doc(userId);
  batch.set(userRef, {
    'name': userData.name,
    'email': userData.email,
    'phone': userData.phone,
    'createdAt': time,
    'updatedAt': time,
  });

  final memberRef = firestore
      .collection('branches')
      .doc(branchId)
      .collection('members')
      .doc(userId);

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
    id: userId,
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
    'user',
    encryptionCipher: HiveAesCipher(await getKey())
  );
  await box.put(userData.keycloakId, UserHive.fromUser(user));
}
