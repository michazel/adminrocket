part of 'notification_bloc.dart';

@freezed
class NotificationEvent with _$NotificationEvent {
  const factory NotificationEvent.onNotificationIdsChange({
    final String? id
  }) = _OnNotificationIdsChange;

  const factory NotificationEvent.onStarted({
    final String? userId,
    final String? role
  }) = _OnStarted;

  const factory NotificationEvent.onSelectAll({
    List<LocalNotification>? notifications,
  }) = _OnSelectAll;

  const factory NotificationEvent.onUpdated({
    final List<LocalNotification>? notifications
  }) = _OnUpdated;

  const factory NotificationEvent.onEditStatus() = _OnEditStatus;

  const factory NotificationEvent.onClear() = _OnClear;
}