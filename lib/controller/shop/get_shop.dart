import 'package:adminrocket/core/util.dart';
import 'package:adminrocket/model/shop/shop.dart';
import 'package:adminrocket/model/shop/shop_hive.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:hive/hive.dart';

Future<Shop?> getShop({
  required String branchId,
  final bool useCache = true
}) async {
  Box metaBox;
  Box<ShopHive> box;

  // --- Step 0: Buka box meta ---
  try {
    metaBox = await Hive.openBox(
      'meta',
      encryptionCipher: HiveAesCipher(await getKey()),
    );
  } catch (e) {
    await Hive.deleteBoxFromDisk('meta');
    metaBox = await Hive.openBox(
      'meta',
      encryptionCipher: HiveAesCipher(await getKey()),
    );
  }

  // --- Step 0b: Buka box shop ---
  try {
    box = await Hive.openBox<ShopHive>(
      'shop',
      encryptionCipher: HiveAesCipher(await getKey()),
    );
  } catch (e) {
    await Hive.deleteBoxFromDisk('shop');
    box = await Hive.openBox<ShopHive>(
      'shop',
      encryptionCipher: HiveAesCipher(await getKey()),
    );
  }

  // --- Step 1: Ambil waktu fetch terakhir ---
  final now = DateTime.now();
  final lastFetchRaw = metaBox.get('lastFetch_shop_$branchId');
  final lastFetch = lastFetchRaw != null ? DateTime.parse(lastFetchRaw) : null;
  final isExpired = lastFetch == null || now.difference(lastFetch).inHours >= 24;

  // --- Step 2: Ambil cache ---
  Shop? cachedShop;
  if (box.isNotEmpty) {
    cachedShop = box.values.first.toShop();
  }

  // Jika ada cache dan belum waktunya refresh → return saja
  if (useCache && cachedShop != null && !isExpired) {
    return cachedShop;
  }

  // --- Step 3: Ambil data dari Firestore ---
  final firestore = FirebaseFirestore.instance;
  final doc = await firestore.collection('branches').doc(branchId).get();

  if (!doc.exists || doc.data() == null) {
    return cachedShop; // fallback ke cache
  }

  final data = doc.data()!;
  final updatedAtFirestore =
      (data['updatedAt'] as Timestamp?)?.toDate();

  // Jika Firestore tidak lebih baru dari cache → return cache
  if (cachedShop != null &&
      updatedAtFirestore != null &&
      lastFetch != null &&
      !updatedAtFirestore.isAfter(lastFetch)) {
    return cachedShop;
  }

  // --- Step 4: Buat fresh shop ---
  final freshShop = Shop(
    id: branchId,
    address: data['address'],
    phone: data['phone'],
    email: data['email'],
    createdAt: (data['createdAt'] as Timestamp?)?.toDate(),
    updatedAt: updatedAtFirestore,
  );

  // --- Step 5: Simpan ke Hive ---
  await box.clear(); // hanya simpan 1 shop per branch
  await box.put(
    branchId,
    ShopHive(
      id: freshShop.id!,
      address: freshShop.address,
      phone: freshShop.phone,
      email: freshShop.email,
      createdAt: freshShop.createdAt,
      updatedAt: freshShop.updatedAt,
    ),
  );

  // Update meta fetch time
  await metaBox.put('lastFetch_shop_$branchId', DateTime.now().toIso8601String());

  return freshShop;
}
