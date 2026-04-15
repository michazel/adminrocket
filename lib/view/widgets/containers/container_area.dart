import 'package:adminrocket/core/custom/custom_colors.dart';
import 'package:adminrocket/core/custom/custom_svg.dart';
import 'package:adminrocket/core/ext.dart';
import 'package:adminrocket/view/blocs/service/service_bloc.dart';
import 'package:adminrocket/view/widgets/buttons/btn.dart';
import 'package:adminrocket/view/widgets/choose_custom/custom_checklist.dart';
import 'package:adminrocket/view/widgets/choose_custom/custom_toggle.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';

class ContainerArea extends StatelessWidget {
  final String id;
  final String title;
  final String desc;
  final Set<String> areaIds;
  final Set<String> areaActiveIds;
  final bool isSelectionMode;
  final bool readOnly;
  final void Function() onTap;
  final void Function() onLongPress;
  final void Function() onTapEdit;

  const ContainerArea({
    super.key,
    required this.id,
    required this.title,
    required this.desc,
    required this.areaIds,
    required this.areaActiveIds,
    required this.isSelectionMode,
    required this.readOnly,
    required this.onTap,
    required this.onLongPress,
    required this.onTapEdit
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: GestureDetector(
        onLongPress: readOnly ? null : onLongPress,
        onTap: readOnly ? null : onTap,
        child: Container(  
          width: MediaQuery.of(context).size.width - 24,
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: CustomColors.semiWhite,
            borderRadius: BorderRadius.circular(12)
          ),
          child: Row(  
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if(!readOnly) if(!isSelectionMode) CustomToggle(  
                id: id,
                selectedIds: areaActiveIds,
                onChange: (val) {
                  context.read<ServiceBloc>().add(ServiceEvent.onAreaActiveIdsChange(id: id));
                },
              ),
              Expanded(
                child: Row(  
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    if(isSelectionMode) CustomChecklist(
                      id: id, 
                      selectedIds: areaIds, 
                      onChanged: (val) {
                        context.read<ServiceBloc>().add(ServiceEvent.onAreaIdsChange(id: val));
                      }
                    ),
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.only(left: 12),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(  
                              children: [
                                SvgPicture.asset(
                                  CustomSvg.area,
                                  colorFilter: const ColorFilter.mode(CustomColors.primaryColor, BlendMode.srcIn),
                                  height: 26,
                                  width: 26,
                                ),
                                0.width4,
                                Text(  
                                  title,
                                  style: const TextStyle(  
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.black
                                  ),
                                  softWrap: true,
                                  overflow: TextOverflow.visible,
                                ),
                              ],
                            ),
                            0.height12,
                            Text(  
                              desc,
                              style: const TextStyle(  
                                fontSize: 14,
                                fontWeight: FontWeight.normal,
                                color: Colors.black
                              ),
                              softWrap: true,
                              overflow: TextOverflow.visible,
                            ),
                          ],
                        ),
                      ),
                    ),
                    if(!readOnly)0.width20,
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
                ),
              ),
            ],
          )
        ),
      ),
    );
  }
}