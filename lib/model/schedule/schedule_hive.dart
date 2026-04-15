import 'package:adminrocket/model/schedule/schedule.dart';
import 'package:hive/hive.dart';

part 'schedule_hive.g.dart';

@HiveType(typeId: 3)
class ScheduleHive extends HiveObject {
  @HiveField(0)
  String day;

  @HiveField(1)
  String startTime;

  @HiveField(2)
  String closeTime;

  @HiveField(3)
  DateTime? createdAt;

  @HiveField(4)
  DateTime? updatedAt;

  ScheduleHive({
    required this.day,
    required this.startTime,
    required this.closeTime,
    this.createdAt,
    this.updatedAt
  });

  /// 🔄 Mapper dari Freezed ke Hive
  factory ScheduleHive.fromSchedule(Schedule schedule) {
    return ScheduleHive(
      day: schedule.day!,
      startTime: schedule.startTime!,
      closeTime: schedule.closeTime!,
      createdAt: schedule.createdAt,
      updatedAt: schedule.updatedAt
    );
  }

  /// 🔄 Mapper dari Hive ke Freezed
  Schedule toSchedule() {
    return Schedule(
      day: day,
      startTime: startTime,
      closeTime: closeTime,
      createdAt: createdAt,
      updatedAt: updatedAt
    );
  }

  ScheduleHive copyWith({
    String? id,
    String? day,
    String? closeTime,
    String? startTime,
    DateTime? createdAt,
    DateTime? updatedAt
  }) {
    return ScheduleHive(
      day: day ?? this.day,
      closeTime: closeTime ?? this.closeTime,
      startTime: startTime ?? this.startTime,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
