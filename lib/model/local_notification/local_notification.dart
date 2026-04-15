import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'local_notification.freezed.dart';
part 'local_notification.g.dart';

@freezed
class LocalNotification with _$LocalNotification {
  const factory LocalNotification({
    String? id, 
    String? title, 
    String? body,
    DateTime? createdAt,
    bool? isRead,
  }) = _LocalNotification;

  factory LocalNotification.fromJson(Map<String, dynamic> json) => _$LocalNotificationFromJson(json);

  /// Helper untuk buat model dari DocumentSnapshot Firestore
  factory LocalNotification.fromFirestore(String id, Map<String, dynamic> data) {
    return LocalNotification(
      id: id,
      title: data['title'] as String,
      body: data['body'] as String?,
      createdAt: (data['createdAt'] as Timestamp?)?.toDate(),
    );
  }
}
