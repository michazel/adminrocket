import 'package:freezed_annotation/freezed_annotation.dart';

part 'car.freezed.dart';
part 'car.g.dart';

@freezed
class Car with _$Car {
  const factory Car({
    String? id, 
    String? userId, 
    String? brand,
    String? plate,
    String? color,
    String? size,
    DateTime? createdAt,
    DateTime? updatedAt
  }) = _Car;

  factory Car.fromJson(Map<String, dynamic> json) => _$CarFromJson(json);
}
