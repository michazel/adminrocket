part of 'notification_bloc.dart';

@freezed
class NotificationState with _$NotificationState {
  const factory NotificationState({
    @Default(null) LocalNotification? notification,
    @Default([]) List<LocalNotification> notifications,
    @Default({}) Set<String> notificationIds,
  }) = _NotificationState;

  factory NotificationState.initial() => const NotificationState();
}
