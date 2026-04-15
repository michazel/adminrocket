import 'package:adminrocket/model/service/service.dart';
import 'package:hive/hive.dart';

part 'service_hive.g.dart';

@HiveType(typeId: 6)
class ServiceHive extends HiveObject {
  @HiveField(0)
  String id;

  @HiveField(1)
  String? categoryId;

  @HiveField(2)
  String? name;

  @HiveField(3)
  int? duration;

  @HiveField(4)
  int? point;

  @HiveField(5)
  bool? isRedeem;

  @HiveField(6)
  bool? isCompliment;

  @HiveField(7)
  Map<String, int>? price;

  @HiveField(8)
  DateTime? createdAt;

  @HiveField(9)
  DateTime? updatedAt;

  ServiceHive({
    required this.id,
    required this.categoryId,
    required this.name,
    required this.duration,
    required this.point,
    required this.isRedeem,
    required this.isCompliment,
    required this.price,
    this.createdAt,
    this.updatedAt
  });

  /// 🔄 Mapper dari Freezed ke Hive
  factory ServiceHive.fromService(Service service) {
    return ServiceHive(
      id: service.id!,
      categoryId: service.categoryId,
      name: service.name,
      duration: service.duration,
      point: service.point,
      isRedeem: service.isRedeem,
      isCompliment: service.isCompliment,
      price: service.price,
      createdAt: service.createdAt,
      updatedAt: service.updatedAt
    );
  }

  /// 🔄 Mapper dari Hive ke Freezed
  Service toService() {
    return Service(
      id: id,
      categoryId: categoryId,
      name: name,
      duration: duration,
      point: point,
      isRedeem: isRedeem,
      isCompliment: isCompliment,
      price: price,
      createdAt: createdAt,
      updatedAt: updatedAt
    );
  }

  ServiceHive copyWith({
    String? id,
    String? categoryId,
    String? name,
    int? duration,
    int? point,
    bool? isRedeem,
    bool? isCompliment,
    Map<String, int>? price,
    DateTime? createdAt,
    DateTime? updatedAt
  }) {
    return ServiceHive(
      id: id ?? this.id,
      categoryId: categoryId ?? this.categoryId,
      name: name ?? this.name,
      duration: duration ?? this.duration,
      point: point ?? this.point,
      isRedeem: isRedeem ?? this.isRedeem,
      isCompliment: isCompliment ?? this.isCompliment,
      price: price ?? this.price,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
