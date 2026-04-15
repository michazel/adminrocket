import 'package:adminrocket/model/category_service/category_service.dart';
import 'package:hive/hive.dart';

part 'category_service_hive.g.dart';

@HiveType(typeId: 4)
class CategoryServiceHive extends HiveObject {
  @HiveField(0)
  String id;

  @HiveField(1)
  String? category;

  @HiveField(2)
  String? choose;

  @HiveField(3)
  bool? isMandatory;

  @HiveField(4)
  DateTime? createdAt;

  @HiveField(5)
  DateTime? updatedAt;

  CategoryServiceHive({
    required this.id,
    required this.category,
    required this.choose,
    required this.isMandatory,
    this.createdAt,
    this.updatedAt
  });

  /// 🔄 Mapper dari Freezed ke Hive
  factory CategoryServiceHive.fromCategory(CategoryService category) {
    return CategoryServiceHive(
      id: category.id!,
      category: category.category!,
      choose: category.choose!,
      isMandatory: category.isMandatory!,
      createdAt: category.createdAt,
      updatedAt: category.updatedAt
    );
  }

  /// 🔄 Mapper dari Hive ke Freezed
  CategoryService toCategory() {
    return CategoryService(
      id: id,
      category: category,
      choose: choose,
      isMandatory: isMandatory,
      createdAt: createdAt,
      updatedAt: updatedAt
    );
  }

  CategoryServiceHive copyWith({
    String? id,
    String? choose,
    String? category,
    bool? isMandatory,
    DateTime? createdAt,
    DateTime? updatedAt
  }) {
    return CategoryServiceHive(
      id: id ?? this.id,
      category: category ?? this.category,
      choose: choose ?? this.choose,
      isMandatory: isMandatory ?? this.isMandatory,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
