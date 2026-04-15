// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'local_notification.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$LocalNotificationImpl _$$LocalNotificationImplFromJson(
  Map<String, dynamic> json,
) => _$LocalNotificationImpl(
  id: json['id'] as String?,
  title: json['title'] as String?,
  body: json['body'] as String?,
  createdAt: json['createdAt'] == null
      ? null
      : DateTime.parse(json['createdAt'] as String),
  isRead: json['isRead'] as bool?,
);

Map<String, dynamic> _$$LocalNotificationImplToJson(
  _$LocalNotificationImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'title': instance.title,
  'body': instance.body,
  'createdAt': instance.createdAt?.toIso8601String(),
  'isRead': instance.isRead,
};
