import 'package:adminrocket/core/custom/custom_colors.dart';
import 'package:adminrocket/core/custom/custom_svg.dart';
import 'package:adminrocket/core/ext.dart';
import 'package:adminrocket/view/blocs/notification/notification_bloc.dart';
import 'package:adminrocket/view/widgets/choose_custom/custom_checklist.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:intl/intl.dart';

class ContainerNotification extends StatelessWidget {
  final String id;
  final Set<String> notificationIds;
  final bool isSelectionMode;
  final String title;
  final String content;
  final DateTime date;
  final bool isRead;
  final void Function() onTap;
  final void Function() onLongPress;

  const ContainerNotification({
    super.key,
    required this.id,
    required this.notificationIds,
    required this.isSelectionMode,
    required this.title,
    required this.content,
    required this.date,
    this.isRead = false,
    required this.onTap,
    required this.onLongPress
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: GestureDetector(
        onLongPress: onLongPress,
        onTap: onTap,
        child: Container(  
          width: MediaQuery.of(context).size.width - 24,
          color: Colors.transparent,
          child: Row(  
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              isSelectionMode ? CustomChecklist(
                id: id, 
                selectedIds: notificationIds, 
                onChanged: (val) {
                  context.read<NotificationBloc>().add(NotificationEvent.onNotificationIdsChange(id: val));
                },
              ) : Stack(
                children: [
                  Container(  
                    width: 30,
                    height: 30,
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      color: Color.fromRGBO(240, 240, 240, 1)
                    ),
                    child: Center(  
                      child: SvgPicture.asset(
                        CustomSvg.sparkle,
                        height: 12,
                        width: 12,
                      )
                    )
                  ),
                  if(!isRead) Transform.translate(
                    offset: const Offset(20, 0),
                    child: Container(  
                      height: 8,
                      width: 8,
                      decoration: const BoxDecoration(
                        color: CustomColors.primaryColor,
                        shape: BoxShape.circle
                      ),
                    ),
                  ),
                ],
              ),
              0.width8,
              Expanded(
                child: Column(  
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(  
                      title,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: Colors.black
                      ),
                    ),
                    0.height4,
                    Text(  
                      content,
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.normal,
                        color: Colors.black
                      )
                    ),
                    0.height4,
                    Row(  
                      children: [
                        Text(  
                          DateFormat('HH:mm | dd MMM yyyy').format(date),
                          style: const TextStyle(  
                            fontSize: 10,
                            fontWeight: FontWeight.w200,
                            color: CustomColors.grey
                          )
                        )
                      ],
                    )
                  ],
                ),
              )
            ],
          )
        ),
      ),
    );
  }
}