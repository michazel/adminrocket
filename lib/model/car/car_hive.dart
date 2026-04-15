import 'package:hive/hive.dart';
import 'package:adminrocket/model/car/car.dart';

part 'car_hive.g.dart';

@HiveType(typeId: 7)
class CarHive extends HiveObject {
  @HiveField(0)
  String id;

  @HiveField(1)
  String? userId;

  @HiveField(2)
  String? plate;

  @HiveField(3)
  String? brand;

  @HiveField(4)
  String? color;

  @HiveField(5)
  String? size;

  @HiveField(6)
  DateTime? createdAt;

  @HiveField(7)
  DateTime? updatedAt;

  CarHive({
    required this.id,
    required this.userId,
    this.plate,
    this.brand,
    this.color,
    this.size,
    this.createdAt,
    this.updatedAt
  });

  /// 🔄 Mapper dari Freezed ke Hive
  factory CarHive.fromCar(Car car) {
    return CarHive(
      id: car.id!,
      userId: car.userId,
      plate: car.plate,
      brand: car.brand,
      color: car.color,
      size: car.size,
      createdAt: car.createdAt,
      updatedAt: car.updatedAt
    );
  }

  /// 🔄 Mapper dari Hive ke Freezed
  Car toCar() {
    return Car(
      id: id,
      userId: userId,
      plate: plate,
      brand: brand,
      color: color,
      size: size,
      createdAt: createdAt,
      updatedAt: updatedAt
    );
  }

  CarHive copyWith({
    String? id, 
    String? userId, 
    String? brand,
    String? plate,
    String? color,
    String? size,
    DateTime? createdAt,
    DateTime? updatedAt
  }) {
    return CarHive(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      plate: plate ?? this.plate,
      brand: brand ?? this.brand,
      color: color ?? this.color,
      size: size ?? this.size,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
