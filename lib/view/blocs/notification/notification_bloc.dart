import 'dart:async';

import 'package:adminrocket/core/util.dart';
import 'package:adminrocket/model/local_notification/local_notification.dart';
import 'package:adminrocket/model/local_notification/local_notification_hive.dart';
import 'package:bloc/bloc.dart';
import 'package:flutter/foundation.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hive/hive.dart';
import 'package:injectable/injectable.dart';

part 'notification_event.dart';
part 'notification_state.dart';
part 'notification_bloc.freezed.dart';

@injectable
class NotificationBloc extends Bloc<NotificationEvent, NotificationState> {
  StreamSubscription? subscription;

  NotificationBloc() : super(NotificationState.initial()) {
    on<NotificationEvent>((event, emit) async {
      await event.when(
        onNotificationIdsChange: (id) {
          final newSelected = Set<String>.from(state.notificationIds);
          if (newSelected.contains(id)) {
            newSelected.remove(id);
          } else {
            newSelected.add(id!);
          }
          emit(state.copyWith(  
            notificationIds: newSelected
          ));
        },
        onUpdated: (notifications) {
          emit(state.copyWith(  
            notifications: notifications ?? []
          ));
        },
        onStarted: (userId, role) async {
          // Ambil cached dulu
          final cached = await getCachedNotifications();
          emit(state.copyWith(
            notifications: cached,
          ));

          // Bersihkan listener lama
          if (subscription != null) {
            await subscription!.cancel();
          }

          // Listen Firestore → Hive → state
          subscription = listenNotifications(
            userId: userId ?? '',
            role: role!,
          ).listen((updated) {
            add(NotificationEvent.onUpdated(notifications: updated));
          });
        },
        onEditStatus: () async {
          final box = await Hive.openBox<LocalNotificationHive>(
            'notifications',
            encryptionCipher: HiveAesCipher(await getKey()),
          );

          for (final id in state.notificationIds) {
            final item = box.get(id);
            if (item != null) {
              final updated = item.copyWith(isRead: true);
              await box.put(id, updated);
            }
          }

          // Emit updated list ke Bloc
          final updatedList = box.values.map((e) => e.toLocalNotification()).toList();
          add(NotificationEvent.onUpdated(
            notifications: updatedList
          ));

          add(const NotificationEvent.onClear());
        },
        onSelectAll: (notifications) {
          if (notifications == null || notifications.isEmpty) return;

          final allIds = notifications.map((n) => n.id ?? '').where((id) => id.isNotEmpty).toSet();

          // jika semua sudah terpilih -> unselect semua
          final isAllSelected = allIds.isNotEmpty && state.notificationIds.containsAll(allIds);

          if (isAllSelected) {
            emit(state.copyWith(notificationIds: {})); // unselect semua
          } else {
            emit(state.copyWith(notificationIds: allIds)); // select semua
          }
        },
        onClear: () {
          emit(state.copyWith(notificationIds: {}));
        }
      );
    });
  }
  
  @override
  Future<void> close() {
    // Penting! Batalkan semua stream saat bloc ditutup
    subscription?.cancel();

    return super.close();
  }
}
