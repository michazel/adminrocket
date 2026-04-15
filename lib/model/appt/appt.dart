import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:adminrocket/model/area/area.dart';
import 'package:adminrocket/model/car/car.dart';
import 'package:adminrocket/model/service/service.dart';
import 'package:adminrocket/model/user/user.dart';

part 'appt.freezed.dart';
part 'appt.g.dart';

@freezed
class Appt with _$Appt {
  const factory Appt({
    String? id,
    String? branchId,
    User? user,
    List<String>? slotKeys,
    List<Service>? services,
    List<Area>? areas,
    Car? car,
    String? shift,
    String? statusAppt,
    String? statusPayment,
    int? getPoint,
    int? usedPoint,
    String? paymentMethod,
    String? paymentName,
    int? redeem,
    int? compliment,
    int? totalPrice,
    String? note,
    DateTime? createdAt,
    DateTime? datePayment,
  }) = _Appt;

  factory Appt.fromJson(Map<String, dynamic> json) => _$ApptFromJson(json);

  factory Appt.fromFirestore(String id, Map<String, dynamic> data) {
    return Appt(
      id: id,
      branchId: data['branchId'] as String?,
      user: data['user'] != null
          ? User(
            id: data['user']['userId'], 
            name: data['user']['name'],
          )
          : null,
      slotKeys: List<String>.from(data['slotKeys'] ?? []),
      statusAppt: data['statusAppt'] as String?,
      statusPayment: data['statusPayment'] as String?,
      services: (data['services'] as List<dynamic>? ?? [])
          .map((s) => Service(
                id: s['id'] as String?,
                name: s['name'] as String?,
                duration: s['duration'] as int?,
                price: {
                  'small': s['price']['small'] as int,
                  'medium': s['price']['medium'] as int,
                  'large': s['price']['large'] as int
                }
              ))
          .toList(),
      areas: (data['areas'] as List<dynamic>? ?? [])
          .map((a) => Area(
                id: a['id'] as String?,
                name: a['name'] as String?,
              ))
          .toList(),
      car: data['car'] != null
          ? Car(
              id: data['car']['id'] as String?,
              brand: data['car']['brand'] as String?,
              plate: data['car']['plate'] as String?,
              size: data['car']['size'] as String?,
              color: data['car']['color'] as String?
            )
          : null,
      shift: data['shift'] as String?,
      paymentMethod: data['paymentMethod'] as String?,
      paymentName: data['paymentName'] as String?,
      redeem: data['redeem'] as int?,
      compliment: data['compliment'] as int?,
      totalPrice: data['totalPrice'] as int?,
      getPoint: data['getPoint'] as int?,
      usedPoint: data['usedPoint'] as int?,
      note: data['note'] as String?,
      createdAt: (data['createdAt'] as Timestamp?)?.toDate(),
      datePayment: (data['datePayment'] as Timestamp?)?.toDate(),
    );
  }
}