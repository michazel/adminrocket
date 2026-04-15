import 'package:adminrocket/model/area/area.dart';
import 'package:hive/hive.dart';

part 'area_hive.g.dart';

@HiveType(typeId: 5)
class AreaHive extends HiveObject {
  @HiveField(0)
  String id;

  @HiveField(1)
  String? name;

  @HiveField(2)
  String? desc;

  @HiveField(3)
  bool? isActive;

  @HiveField(4)
  List<String>? allowedCategories;

  @HiveField(5)
  DateTime? createdAt;

  @HiveField(6)
  DateTime? updatedAt;

  AreaHive({
    required this.id,
    required this.name,
    required this.desc,
    required this.isActive,
    required this.allowedCategories,
    this.createdAt,
    this.updatedAt
  });

  /// 🔄 Mapper dari Freezed ke Hive
  factory AreaHive.fromArea(Area area) {
    return AreaHive(
      id: area.id!,
      name: area.name,
      desc: area.desc,
      isActive: area.isActive,
      allowedCategories: area.allowedCategories,
      createdAt: area.createdAt,
      updatedAt: area.updatedAt
    );
  }

  /// 🔄 Mapper dari Hive ke Freezed
  Area toArea() {
    return Area(
      id: id,
      name: name,
      desc: desc,
      isActive: isActive,
      allowedCategories: allowedCategories,
      createdAt: createdAt,
      updatedAt: updatedAt
    );
  }

  AreaHive copyWith({
    String? id,
    String? name,
    String? desc,
    bool? isActive,
    List<String>? allowedCategories,
    DateTime? createdAt,
    DateTime? updatedAt
  }) {
    return AreaHive(
      id: id ?? this.id,
      name: name ?? this.name,
      desc: desc ?? this.desc,
      isActive: isActive ?? this.isActive,
      allowedCategories: allowedCategories ?? this.allowedCategories,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
