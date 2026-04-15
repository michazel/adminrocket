// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'category_service.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$CategoryServiceImpl _$$CategoryServiceImplFromJson(
  Map<String, dynamic> json,
) => _$CategoryServiceImpl(
  id: json['id'] as String?,
  category: json['category'] as String?,
  choose: json['choose'] as String?,
  isMandatory: json['isMandatory'] as bool?,
  createdAt: json['createdAt'] == null
      ? null
      : DateTime.parse(json['createdAt'] as String),
  updatedAt: json['updatedAt'] == null
      ? null
      : DateTime.parse(json['updatedAt'] as String),
);

Map<String, dynamic> _$$CategoryServiceImplToJson(
  _$CategoryServiceImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'category': instance.category,
  'choose': instance.choose,
  'isMandatory': instance.isMandatory,
  'createdAt': instance.createdAt?.toIso8601String(),
  'updatedAt': instance.updatedAt?.toIso8601String(),
};
