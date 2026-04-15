import 'package:adminrocket/model/local_notification/local_notification.dart';
import 'package:hive/hive.dart';

part 'local_notification_hive.g.dart';

@HiveType(typeId: 10)
class LocalNotificationHive extends HiveObject {
  @HiveField(0)
  String id;

  @HiveField(1)
  String? title;

  @HiveField(2)
  String? body;

  @HiveField(3)
  DateTime? createdAt;

  @HiveField(4)
  bool? isRead;

  LocalNotificationHive({
    required this.id,
    this.title,
    this.body,
    this.createdAt,
    this.isRead,
  });

  /// 🔄 Mapper dari Freezed ke Hive
  factory LocalNotificationHive.fromLocalNotification(LocalNotification localNotification) {
    return LocalNotificationHive(
      id: localNotification.id!,
      title: localNotification.title,
      body: localNotification.body,
      createdAt: localNotification.createdAt,
      isRead: localNotification.isRead,
    );
  }

  /// 🔄 Mapper dari Hive ke Freezed
  LocalNotification toLocalNotification() {
    return LocalNotification(
      id: id,
      title: title,
      body: body,
      createdAt: createdAt,
      isRead: isRead,
    );
  }

  LocalNotificationHive copyWith({
    String? id, 
    String? title, 
    String? body,
    DateTime? createdAt,
    bool? isRead,
  }) {
    return LocalNotificationHive(
      id: id ?? this.id,
      title: title ?? this.title,
      body: body ?? this.body,
      createdAt: createdAt ?? this.createdAt,
      isRead: isRead ?? this.isRead,
    );
  }
}
