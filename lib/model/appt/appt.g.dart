// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'appt.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ApptImpl _$$ApptImplFromJson(Map<String, dynamic> json) => _$ApptImpl(
  id: json['id'] as String?,
  branchId: json['branchId'] as String?,
  user: json['user'] == null
      ? null
      : User.fromJson(json['user'] as Map<String, dynamic>),
  slotKeys: (json['slotKeys'] as List<dynamic>?)
      ?.map((e) => e as String)
      .toList(),
  services: (json['services'] as List<dynamic>?)
      ?.map((e) => Service.fromJson(e as Map<String, dynamic>))
      .toList(),
  areas: (json['areas'] as List<dynamic>?)
      ?.map((e) => Area.fromJson(e as Map<String, dynamic>))
      .toList(),
  car: json['car'] == null
      ? null
      : Car.fromJson(json['car'] as Map<String, dynamic>),
  shift: json['shift'] as String?,
  statusAppt: json['statusAppt'] as String?,
  statusPayment: json['statusPayment'] as String?,
  getPoint: (json['getPoint'] as num?)?.toInt(),
  usedPoint: (json['usedPoint'] as num?)?.toInt(),
  paymentMethod: json['paymentMethod'] as String?,
  paymentName: json['paymentName'] as String?,
  redeem: (json['redeem'] as num?)?.toInt(),
  compliment: (json['compliment'] as num?)?.toInt(),
  totalPrice: (json['totalPrice'] as num?)?.toInt(),
  note: json['note'] as String?,
  createdAt: json['createdAt'] == null
      ? null
      : DateTime.parse(json['createdAt'] as String),
  datePayment: json['datePayment'] == null
      ? null
      : DateTime.parse(json['datePayment'] as String),
);

Map<String, dynamic> _$$ApptImplToJson(_$ApptImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'branchId': instance.branchId,
      'user': instance.user,
      'slotKeys': instance.slotKeys,
      'services': instance.services,
      'areas': instance.areas,
      'car': instance.car,
      'shift': instance.shift,
      'statusAppt': instance.statusAppt,
      'statusPayment': instance.statusPayment,
      'getPoint': instance.getPoint,
      'usedPoint': instance.usedPoint,
      'paymentMethod': instance.paymentMethod,
      'paymentName': instance.paymentName,
      'redeem': instance.redeem,
      'compliment': instance.compliment,
      'totalPrice': instance.totalPrice,
      'note': instance.note,
      'createdAt': instance.createdAt?.toIso8601String(),
      'datePayment': instance.datePayment?.toIso8601String(),
    };
