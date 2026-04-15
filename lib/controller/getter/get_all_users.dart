import 'package:adminrocket/core/util.dart';
import 'package:adminrocket/model/user/user.dart';
import 'package:adminrocket/model/user/user_hive.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:hive/hive.dart';

Future<List<User>> getAllUsers({
  required String branchId,
  final bool useCache = true
}) async {
  const metaBoxName = 'meta';
  const boxName = 'users';

  Box metaBox;
  Box<UserHive> box;

  // --- Safe open meta box ---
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

  // --- Check cache expiration (8 jam) ---
  final now = DateTime.now();
  final lastFetchRaw = metaBox.get('lastFetch_users');
  final lastFetch = lastFetchRaw != null ? DateTime.parse(lastFetchRaw) : null;
  final isExpired = lastFetch == null || now.difference(lastFetch).inHours >= 8;

  // --- Ambil cache lebih dulu ---
  final cached = box.values.map((h) => h.toUser()).toList();

  if (useCache && cached.isNotEmpty && !isExpired) {
    return cached;
  }

  final firestore = FirebaseFirestore.instance;

  try {
    // --- Fetch Firestore ---
    Query<Map<String, dynamic>> query = firestore
      .collection('branches')
      .doc(branchId)
      .collection('members');

    if (lastFetch != null) {
      query = query.where('updatedAt', isGreaterThan: lastFetch);
    }

    // --- Step 3: Eksekusi query ---
    final snapshot = await query.get();
    List<User> fresh = [];

    for (final doc in snapshot.docs) {
      final data = doc.data();
      final deletedAt = data['deletedAt'] as Timestamp?;

      // 👉 JIKA DATA DI-DELETE
      if (deletedAt != null) {
        await box.delete(doc.id); // hapus dari Hive
        continue;
      }

      final user = User(
        id: doc.id,
        keycloakId: data['keycloakId'] as String?,
        name: data['name'] as String?,
        phone: data['phone'] as String?,
        email: data['email'] as String?,
        point: data['point'] as int?,
        role: data['role'] as String?,
        pictureUrl: data['pictureUrl'] as String?,
        createdAt: (data['createdAt'] as Timestamp?)?.toDate(),
        updatedAt: (data['updatedAt'] as Timestamp?)?.toDate(),
      );

      fresh.add(user);

      // gunakan id fallback jika keycloakId null
      final hiveKey = user.keycloakId ?? user.phone ?? user.id!;

      final existing = box.get(hiveKey);
      if (existing == null || existing.toUser() != user) {
        await box.put(hiveKey, UserHive.fromUser(user));
      }
    }

    // Update meta timestamp
    await metaBox.put('lastFetch_users', DateTime.now().toIso8601String());

    return box.values.map((h) => h.toUser()).toList();

  } catch (_) {
    // --- Offline fallback ---
    return cached;
  }
}
