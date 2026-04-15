// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'service.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ServiceImpl _$$ServiceImplFromJson(Map<String, dynamic> json) =>
    _$ServiceImpl(
      id: json['id'] as String?,
      categoryId: json['categoryId'] as String?,
      name: json['name'] as String?,
      duration: (json['duration'] as num?)?.toInt(),
      point: (json['point'] as num?)?.toInt(),
      isRedeem: json['isRedeem'] as bool?,
      isCompliment: json['isCompliment'] as bool?,
      price: (json['price'] as Map<String, dynamic>?)?.map(
        (k, e) => MapEntry(k, (e as num).toInt()),
      ),
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
      updatedAt: json['updatedAt'] == null
          ? null
          : DateTime.parse(json['updatedAt'] as String),
    );

Map<String, dynamic> _$$ServiceImplToJson(_$ServiceImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'categoryId': instance.categoryId,
      'name': instance.name,
      'duration': instance.duration,
      'point': instance.point,
      'isRedeem': instance.isRedeem,
      'isCompliment': instance.isCompliment,
      'price': instance.price,
      'createdAt': instance.createdAt?.toIso8601String(),
      'updatedAt': instance.updatedAt?.toIso8601String(),
    };
