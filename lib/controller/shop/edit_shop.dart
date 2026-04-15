import 'package:adminrocket/core/util.dart';
import 'package:adminrocket/model/shop/shop.dart';
import 'package:adminrocket/model/shop/shop_hive.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:hive/hive.dart';

Future<void> editShop({
  required String branchId,
  required Shop shopData,
}) async {
  final time = FieldValue.serverTimestamp();
  final now = DateTime.now();
  final firestore = FirebaseFirestore.instance;

  final userRef = firestore.collection('branches').doc(branchId);

  final batch = firestore.batch();

  // 1. Update di /users/{userId}
  batch.update(userRef, {
    'address': shopData.address,
    'phone': shopData.phone,
    'email': shopData.email,
    'updatedAt': time,
  });

  // 2. Update di /branches/{branchId}
  final memberData = <String, dynamic>{};
  if (shopData.address != null) memberData['address'] = shopData.address;
  if (shopData.email != null) memberData['email'] = shopData.email;
  if (shopData.phone != null) memberData['phone'] = shopData.phone;

  // commit batch
  await batch.commit();

  // 3. Update juga di Hive
  final box = await Hive.openBox<ShopHive>(
    'shop',
    encryptionCipher: HiveAesCipher(await getKey()),
  );
  final shop = box.get(branchId);

  if (shop != null) {
    final updatedShop = shop.copyWith(
      address: shopData.address ?? shop.address,
      phone: shopData.phone ?? shop.phone,
      email: shopData.email ?? shop.email,
      updatedAt: now
    );

    await box.put(branchId, updatedShop);
  }
}
