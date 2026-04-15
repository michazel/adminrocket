import 'package:adminrocket/model/local_notification/local_notification.dart';
import 'package:adminrocket/view/widgets/buttons/btn.dart';
import 'package:adminrocket/view/widgets/buttons/btn_footer_animated.dart';
import 'package:adminrocket/view/widgets/choose_custom/custom_checklist_header.dart';
import 'package:adminrocket/view/widgets/containers/container_notification.dart';
import 'package:auto_route/annotations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:adminrocket/core/custom/custom_colors.dart';
import 'package:adminrocket/core/ext.dart';
import 'package:adminrocket/view/blocs/notification/notification_bloc.dart';

@RoutePage()
class NotificationPage extends StatelessWidget {
  const NotificationPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Stack( 
        children: [
          ScrollConfiguration(
            behavior: const ScrollBehavior().copyWith(overscroll: false),
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: BlocSelector<NotificationBloc, NotificationState, List<LocalNotification>>(
                  selector: (state) => state.notifications,
                  builder: (_, notifications) {
                    final readCount = notifications.where((n) => (n.isRead ?? false) == false).length;
            
                    return Column(  
                      children: [
                        Row(  
                          children: [
                            const Text(  
                              'Pesan',
                              style: TextStyle(  
                                fontSize: 14,
                                fontWeight: FontWeight.bold
                              )
                            ),
                            0.width2,
                            Container(  
                              height: 18,
                              width: 20,
                              decoration: BoxDecoration(
                                color: CustomColors.primaryColor,
                                borderRadius: BorderRadius.circular(8)
                              ),
                              child: Center(  
                                child: Text(  
                                  readCount.toString(),
                                  style: const TextStyle(  
                                    color: Colors.white,
                                    fontSize: 11
                                  )
                                ),
                              )
                            ),
                          ],
                        ),
                        0.height12,
                        Container(
                          height: 0.2,
                          color: CustomColors.grey,
                          margin: const EdgeInsets.symmetric(horizontal: 4),
                        ),
                        BlocSelector<NotificationBloc, NotificationState, Set<String>>(
                          selector: (state) => state.notificationIds,
                          builder: (_, notificationIds) {
                            final isSelectionMode = notificationIds.isNotEmpty;
                        
                            return Column(  
                              children: [
                                0.height12,
                                if(isSelectionMode) Row(  
                                  children: [
                                    CustomChecklistHeader(  
                                      selectedIds: notificationIds,
                                      totalData: notifications.length,
                                      onTap: () {
                                        context.read<NotificationBloc>().add(NotificationEvent.onSelectAll(
                                          notifications: notifications
                                        ));
                                      }
                                    ),
                                    0.width12,
                                    const Text(  
                                      'Pilih Semua',
                                      style: TextStyle(  
                                        fontWeight: FontWeight.w600,
                                        fontSize: 14,
                                        color: Colors.black
                                      )
                                    ),
                                    if(isSelectionMode) const Spacer(flex: 1),
                                    if(isSelectionMode) Btn(  
                                      height: 40,
                                      colorBtn: CustomColors.primaryColor,
                                      text: 'Selesai',
                                      textColor: Colors.white,
                                      fontSize: 11,
                                      borderRadius: BorderRadius.circular(15),
                                      onTap: () {
                                        context.read<NotificationBloc>().add(const NotificationEvent.onClear());
                                      },
                                    )
                                  ],
                                ),
                                0.height16,
                                ...notifications.map((notification) {
                                  final id = notification.id;
                                        
                                  return ContainerNotification(  
                                    id: id ?? '',
                                    isRead: notification.isRead ?? false,
                                    notificationIds: notificationIds,
                                    isSelectionMode: isSelectionMode,
                                    title: notification.title ?? '',
                                    content: notification.body ?? '',
                                    date: notification.createdAt ?? DateTime.now(),
                                    onLongPress: () {
                                      context.read<NotificationBloc>().add(NotificationEvent.onNotificationIdsChange(id: id));
                                    },
                                    onTap: () {
                                      if (isSelectionMode) {
                                        context.read<NotificationBloc>().add(NotificationEvent.onNotificationIdsChange(id: id));
                                      } 
                                    },
                                  );
                                })
                              ],
                            );
                          }
                        ),
                        const SizedBox(height: 90 + 12)
                      ],
                    );
                  }
                ),
              ),
            ),
          ),
          BlocSelector<NotificationBloc, NotificationState, Set<String>>(
            selector: (state) => state.notificationIds,
            builder: (_, notificationIds) => BtnFooterAnimated(  
              selectedIds: notificationIds,
              text: 'Tandai Baca',
              backgroundColor: Colors.white,
              borderColor: CustomColors.grey,
              textColor: CustomColors.grey,
              onTap: () {
                context.read<NotificationBloc>().add(const NotificationEvent.onEditStatus());
              }
            ),
          )
        ],
      ),
    );
  }
}