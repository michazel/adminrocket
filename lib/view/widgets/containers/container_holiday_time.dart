import 'package:adminrocket/core/custom/custom_colors.dart';
import 'package:adminrocket/core/ext.dart';
import 'package:adminrocket/view/blocs/setting/setting_bloc.dart';
import 'package:adminrocket/view/widgets/buttons/btn.dart';
import 'package:adminrocket/view/widgets/choose_custom/custom_checklist.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

class ContainerHolidayTime extends StatelessWidget {
  final String id;
  final Set<String> holidayIds;
  final String title;
  final DateTime dateFrom;
  final DateTime dateUntil;
  final DateTime timeFrom;
  final DateTime timeUntil;
  final String desc;
  final bool isSelectionMode;
  final bool readOnly;
  final void Function() onTap;
  final void Function() onTapEdit;
  final void Function() onLongPress;

  const ContainerHolidayTime({
    super.key,
    required this.id,
    required this.holidayIds,
    required this.title,
    required this.dateFrom,
    required this.dateUntil,
    required this.timeFrom,
    required this.timeUntil,
    required this.desc,
    required this.isSelectionMode,
    required this.readOnly,
    required this.onTap,
    required this.onTapEdit,
    required this.onLongPress,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: GestureDetector(
        onTap: readOnly ? null : onTap,
        onLongPress: readOnly ? null : onLongPress,
        child: Container(  
          width: MediaQuery.of(context).size.width - 24,
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 24),
          decoration: BoxDecoration(
            color: CustomColors.semiWhite,
            borderRadius: BorderRadius.circular(12)
          ),
          child: Row(
            children: [
              if(isSelectionMode) CustomChecklist(
                id: id, 
                selectedIds: holidayIds, 
                onChanged: (val) {
                  context.read<SettingBloc>().add(SettingEvent.onHolidayIdsChange(id: val));
                }
              ),
              Expanded(
                child: AnimatedPadding(
                  duration: const Duration(milliseconds: 300),
                  padding: isSelectionMode ? const EdgeInsets.only(left: 12) : EdgeInsets.zero,
                  child: Column(  
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(  
                        "${DateFormat('dd MMM yyyy', 'id_ID').format(dateFrom)} - ${DateFormat('dd MMM yyyy', 'id_ID').format(dateUntil)}",
                        style: const TextStyle(  
                          fontSize: 18,
                          color: Colors.black,
                          fontWeight: FontWeight.bold
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      0.height8,
                      const Text(  
                        'Jam operasional',
                        style: TextStyle(  
                          fontSize: 12,
                          color: Colors.black,
                          fontWeight: FontWeight.normal
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      0.height4,
                      Text(  
                        "${DateFormat('HH:mm').format(timeFrom)} - ${DateFormat('HH:mm').format(timeUntil)}",
                        style: const TextStyle(  
                          fontSize: 12,
                          color: Colors.black,
                          fontWeight: FontWeight.bold
                        ),
                        softWrap: true,
                        overflow: TextOverflow.visible,
                      ),
                    ],
                  ),
                ),
              ),
              if(!readOnly) 0.width16,
              if(!readOnly) Btn(  
                onTap: onTapEdit,
                colorBtn: CustomColors.primaryColor,
                text: 'Edit',
                textColor: Colors.white,
                borderRadius: BorderRadius.circular(15),
                height: 35,
                width: 60,
              )
            ],
          )
        ),
      ),
    );
  }
}