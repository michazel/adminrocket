// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'holiday.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$HolidayImpl _$$HolidayImplFromJson(Map<String, dynamic> json) =>
    _$HolidayImpl(
      id: json['id'] as String?,
      title: json['title'] as String?,
      desc: json['desc'] as String?,
      dateFrom: json['dateFrom'] == null
          ? null
          : DateTime.parse(json['dateFrom'] as String),
      dateUntil: json['dateUntil'] == null
          ? null
          : DateTime.parse(json['dateUntil'] as String),
      timeFrom: json['timeFrom'] == null
          ? null
          : DateTime.parse(json['timeFrom'] as String),
      timeUntil: json['timeUntil'] == null
          ? null
          : DateTime.parse(json['timeUntil'] as String),
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
      updatedAt: json['updatedAt'] == null
          ? null
          : DateTime.parse(json['updatedAt'] as String),
    );

Map<String, dynamic> _$$HolidayImplToJson(_$HolidayImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'desc': instance.desc,
      'dateFrom': instance.dateFrom?.toIso8601String(),
      'dateUntil': instance.dateUntil?.toIso8601String(),
      'timeFrom': instance.timeFrom?.toIso8601String(),
      'timeUntil': instance.timeUntil?.toIso8601String(),
      'createdAt': instance.createdAt?.toIso8601String(),
      'updatedAt': instance.updatedAt?.toIso8601String(),
    };
