import 'package:adminrocket/model/holiday/holiday.dart';
import 'package:hive/hive.dart';

part 'holiday_hive.g.dart';

@HiveType(typeId: 2)
class HolidayHive extends HiveObject {
  @HiveField(0)
  String id;

  @HiveField(1)
  String? title;

  @HiveField(2)
  String? desc;

  @HiveField(3)
  DateTime? dateFrom;

  @HiveField(4)
  DateTime? dateUntil;

  @HiveField(5)
  DateTime? timeFrom;

  @HiveField(6)
  DateTime? timeUntil;

  @HiveField(7)
  DateTime? createdAt;

  @HiveField(8)
  DateTime? updatedAt;

  HolidayHive({
    required this.id,
    this.title,
    this.desc,
    this.dateFrom,
    this.dateUntil,
    this.timeFrom,
    this.timeUntil,
    this.createdAt,
    this.updatedAt
  });

  /// 🔄 Mapper dari Freezed ke Hive
  factory HolidayHive.fromHoliday(Holiday holiday) {
    return HolidayHive(
      id: holiday.id!,
      title: holiday.title,
      desc: holiday.desc,
      dateFrom: holiday.dateFrom,
      dateUntil: holiday.dateUntil,
      timeFrom: holiday.timeFrom,
      timeUntil: holiday.timeUntil,
      createdAt: holiday.createdAt,
      updatedAt: holiday.updatedAt
    );
  }

  /// 🔄 Mapper dari Hive ke Freezed
  Holiday toHoliday() {
    return Holiday(
      id: id,
      title: title,
      desc: desc,
      dateFrom: dateFrom,
      dateUntil: dateUntil,
      timeFrom: timeFrom,
      timeUntil: timeUntil,
      createdAt: createdAt,
      updatedAt: updatedAt
    );
  }

  HolidayHive copyWith({
    String? id,
    String? title,
    String? desc,
    DateTime? dateFrom,
    DateTime? dateUntil,
    DateTime? timeFrom,
    DateTime? timeUntil,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return HolidayHive(
      id: id ?? this.id,
      title: title ?? this.title,
      desc: desc ?? this.desc,
      dateFrom: dateFrom ?? this.dateFrom,
      dateUntil: dateUntil ?? this.dateUntil,
      timeFrom: timeFrom ?? this.timeFrom,
      timeUntil: timeUntil ?? this.timeUntil,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
