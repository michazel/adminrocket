import 'package:adminrocket/core/util.dart';
import 'package:adminrocket/model/category_service/category_service.dart';
import 'package:adminrocket/model/category_service/category_service_hive.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:hive_flutter/hive_flutter.dart';

Future<String> addCategory({
  required String branchId,
  required CategoryService categoryData, 
}) async {
  final time = FieldValue.serverTimestamp();
  final now = DateTime.now();
  final firestore = FirebaseFirestore.instance;
  final categoryId = firestore.collection('branches')
  .doc(branchId)
  .collection('categories')
  .doc().id;

  // buat batch agar atomic
  final batch = firestore.batch();

  final serviceRef = firestore.collection('branches')
  .doc(branchId)
  .collection('categories')
  .doc(categoryId);
  
  batch.set(serviceRef, {
    'category': categoryData.category,
    'choose': categoryData.choose,
    'isMandatory': categoryData.isMandatory,
    'createdAt': time,
    'updatedAt': time,
  });

  // commit sekali
  await batch.commit();

  final category = CategoryService(
    id: categoryId,
    category: categoryData.category,
    choose: categoryData.choose,
    isMandatory: categoryData.isMandatory,
    createdAt: now,
    updatedAt: now,
  );

  final box = await Hive.openBox<CategoryServiceHive>(
    'categories',
    encryptionCipher: HiveAesCipher(await getKey())
  );
  await box.put(categoryId, CategoryServiceHive.fromCategory(category));

  return categoryId;
}
