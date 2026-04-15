import 'package:adminrocket/core/util.dart';
import 'package:adminrocket/model/category_service/category_service.dart';
import 'package:adminrocket/model/category_service/category_service_hive.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:hive_flutter/hive_flutter.dart';

Future<void> editCategory({
  required String branchId,
  required CategoryService categoryData,
}) async {
  final time = FieldValue.serverTimestamp();
  final now = DateTime.now();
  final firestore = FirebaseFirestore.instance;

  final categoryRef = firestore.collection('branches')
  .doc(branchId)
  .collection('categories')
  .doc(categoryData.id);

  final batch = firestore.batch();
  batch.update(categoryRef, {
    'category': categoryData.category,
    'choose': categoryData.choose,
    'isMandatory': categoryData.isMandatory,
    'updatedAt': time
  });
  await batch.commit();

  // update juga di Hive
  final box = await Hive.openBox<CategoryServiceHive>(
    'categories',
    encryptionCipher: HiveAesCipher(await getKey())
  );
  final category = box.get(categoryData.id);

  if (category != null) {
    final updatedCategory = category.copyWith(
      category: categoryData.category?? category.category,
      choose: categoryData.choose ?? category.choose,
      isMandatory: categoryData.isMandatory ?? category.isMandatory,
      updatedAt: now
    );

    await box.put(categoryData.id, updatedCategory);
  }
}
