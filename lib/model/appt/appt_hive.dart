import 'package:hive/hive.dart';
import 'package:adminrocket/model/appt/appt.dart';
import 'package:adminrocket/model/area/area_hive.dart';
import 'package:adminrocket/model/car/car_hive.dart';
import 'package:adminrocket/model/service/service_hive.dart';
import 'package:adminrocket/model/user/user_hive.dart';

part 'appt_hive.g.dart';

@HiveType(typeId: 8)
class ApptHive extends HiveObject {
  @HiveField(0)
  String id;

  @HiveField(1)
  String? branchId;

  @HiveField(2)
  UserHive? user;

  @HiveField(3)
  List<String>? slotKeys;

  @HiveField(4)
  List<ServiceHive>? services;

  @HiveField(5)
  List<AreaHive>? areas;

  @HiveField(6)
  CarHive? car;

  @HiveField(7)
  String? shift;

  @HiveField(8)
  String? statusAppt;

  @HiveField(9)
  String? statusPayment;

  @HiveField(10)
  int? getPoint;

  @HiveField(11)
  int? usedPoint;

  @HiveField(12)
  String? paymentMethod;

  @HiveField(13)
  String? paymentName;

  @HiveField(14)
  int? redeem;

  @HiveField(15)
  int? compliment;

  @HiveField(16)
  int? totalPrice;

  @HiveField(17)
  String? note;

  @HiveField(18)
  DateTime? createdAt;

  @HiveField(19)
  DateTime? datePayment;

  ApptHive({
    required this.id,
    this.branchId,
    this.user,
    this.slotKeys,
    this.services = const [],
    this.areas = const [],
    this.car,
    this.shift,
    this.statusAppt,
    this.statusPayment,
    this.getPoint,
    this.usedPoint,
    this.paymentMethod,
    this.paymentName,
    this.redeem,
    this.compliment,
    this.totalPrice,
    this.note,
    this.createdAt,
    this.datePayment,
  });

  factory ApptHive.fromAppt(Appt appt) {
    return ApptHive(
      id: appt.id ?? '',
      branchId: appt.branchId,
      user: UserHive.fromUser(appt.user!),
      slotKeys: appt.slotKeys,
      services: appt.services
          ?.map((s) => ServiceHive.fromService(s))
          .toList(),
      areas: appt.areas
          ?.map((a) => AreaHive.fromArea(a))
          .toList(),
      car: appt.car != null ? CarHive.fromCar(appt.car!) : null,
      shift: appt.shift,
      statusAppt: appt.statusAppt,
      statusPayment: appt.statusPayment,
      getPoint: appt.getPoint,
      usedPoint: appt.usedPoint,
      paymentMethod: appt.paymentMethod,
      paymentName: appt.paymentName,
      redeem: appt.redeem,
      compliment: appt.compliment,
      totalPrice: appt.totalPrice,
      note: appt.note,
      createdAt: appt.createdAt,
      datePayment: appt.datePayment,
    );
  }

  /// Mapper dari Hive ke Freezed
  Appt toAppt() {
    return Appt(
      id: id,
      branchId: branchId,
      user: user!.toUser(),
      slotKeys: slotKeys,
      services: services
          ?.map((s) => s.toService())
          .toList(),
      areas: areas
          ?.map((a) => a.toArea())
          .toList(),
      car: car?.toCar(),
      shift: shift,
      statusAppt: statusAppt,
      statusPayment: statusPayment,
      getPoint: getPoint,
      usedPoint: usedPoint,
      paymentMethod: paymentMethod,
      paymentName: paymentName,
      redeem: redeem,
      compliment: compliment,
      totalPrice: totalPrice,
      note: note,
      createdAt: createdAt,
      datePayment: datePayment,
    );
  }

  ApptHive copyWith({
    String? id,
    String? branchId,
    UserHive? user,
    List<String>? slotKeys,
    List<ServiceHive>? services,
    List<AreaHive>? areas,
    CarHive? car,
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
  }) {
    return ApptHive(
      id: id ?? this.id,
      branchId: branchId ?? this.branchId,
      user: user ?? this.user,
      slotKeys: slotKeys ?? this.slotKeys,
      services: services ?? this.services,
      areas: areas ?? this.areas,
      car: car ?? this.car,
      shift: shift ?? this.shift,
      statusAppt: statusAppt ?? this.statusAppt,
      statusPayment: statusPayment ?? this.statusPayment,
      getPoint: getPoint ?? this.getPoint,
      usedPoint: usedPoint ?? this.usedPoint,
      paymentMethod: paymentMethod ?? this.paymentMethod,
      paymentName: paymentName ?? this.paymentName,
      redeem: redeem ?? this.redeem,
      compliment: compliment ?? this.compliment,
      totalPrice: totalPrice ?? this.totalPrice,
      note: note ?? this.note,
      createdAt: createdAt ?? this.createdAt,
      datePayment: datePayment ?? this.datePayment,
    );
  }
}
