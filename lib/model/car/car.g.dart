// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'car.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$CarImpl _$$CarImplFromJson(Map<String, dynamic> json) => _$CarImpl(
  id: json['id'] as String?,
  userId: json['userId'] as String?,
  brand: json['brand'] as String?,
  plate: json['plate'] as String?,
  color: json['color'] as String?,
  size: json['size'] as String?,
  createdAt: json['createdAt'] == null
      ? null
      : DateTime.parse(json['createdAt'] as String),
  updatedAt: json['updatedAt'] == null
      ? null
      : DateTime.parse(json['updatedAt'] as String),
);

Map<String, dynamic> _$$CarImplToJson(_$CarImpl instance) => <String, dynamic>{
  'id': instance.id,
  'userId': instance.userId,
  'brand': instance.brand,
  'plate': instance.plate,
  'color': instance.color,
  'size': instance.size,
  'createdAt': instance.createdAt?.toIso8601String(),
  'updatedAt': instance.updatedAt?.toIso8601String(),
};
