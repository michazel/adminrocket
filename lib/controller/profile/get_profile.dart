import 'package:adminrocket/core/util.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:adminrocket/model/user/user.dart';
import 'package:adminrocket/model/user/user_hive.dart';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:hive/hive.dart';

Future<User?> getProfile({
  required String keycloakId,
  required String branchId,
  final bool useCache = true,
}) async {
  const metaBoxName = 'meta';
  const boxName = 'user';

  Box metaBox;
  Box<UserHive> box;

  // --- Safe open metaBox ---
  try {
    metaBox = await Hive.openBox(
      metaBoxName,
      encryptionCipher: HiveAesCipher(await getKey()),
    );
  } catch (_) {
    await Hive.deleteBoxFromDisk(metaBoxName);
    metaBox = await Hive.openBox(
      metaBoxName,
      encryptionCipher: HiveAesCipher(await getKey()),
    );
  }

  // --- Safe open user box ---
  try {
    box = await Hive.openBox<UserHive>(
      boxName,
      encryptionCipher: HiveAesCipher(await getKey()),
    );
  } catch (_) {
    await Hive.deleteBoxFromDisk(boxName);
    box = await Hive.openBox<UserHive>(
      boxName,
      encryptionCipher: HiveAesCipher(await getKey()),
    );
  }

  // --- Ambil cache ---
  final cachedHive = box.get(keycloakId);
  final cachedUser = cachedHive?.toUser();

  // --- Check expiration ---
  final now = DateTime.now();
  final lastFetchRaw = metaBox.get('lastFetch_user_$keycloakId');
  final lastFetch = lastFetchRaw != null ? DateTime.parse(lastFetchRaw) : null;
  final isExpired = lastFetch == null || now.difference(lastFetch).inHours >= 24;
  
  if (useCache && cachedUser != null && !isExpired) {
    return cachedUser;
  }

  final firestore = FirebaseFirestore.instance;

  try {
    // --- Query Firestore (TANPA filter deletedAt) ---
    Query<Map<String, dynamic>> query = firestore
        .collection('branches')
        .doc(branchId)
        .collection('members')
        .where('keycloakId', isEqualTo: keycloakId);

    if (lastFetch != null) {
      query = query.where('updatedAt', isGreaterThan: lastFetch);
    }

    final snapshot = await query.limit(1).get();

    if (snapshot.docs.isNotEmpty) {
      final doc = snapshot.docs.first;
      final data = doc.data();

      final freshUser = User(
        id: doc.id,
        keycloakId: data['keycloakId'],
        name: data['name'],
        phone: data['phone'],
        email: data['email'],
        pictureUrl: data['pictureUrl'],
        point: data['point'],
        role: data['role'],
        createdAt: (data['createdAt'] as Timestamp?)?.toDate(),
        updatedAt: (data['updatedAt'] as Timestamp?)?.toDate(),
      );

      // --- Update Hive jika berubah ---
      if (cachedUser == null || cachedUser != freshUser) {
        await box.put(
          keycloakId,
          UserHive.fromUser(freshUser),
        );
      }
    }
    
    await metaBox.put(
      'lastFetch_user_$keycloakId',
      DateTime.now().toIso8601String(),
    );
    return box.get(keycloakId)?.toUser();
  } catch (_) {
    return box.get(keycloakId)?.toUser();
  }
}
