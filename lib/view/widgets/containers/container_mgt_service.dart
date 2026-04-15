import 'package:adminrocket/core/custom/custom_colors.dart';
import 'package:adminrocket/core/custom/custom_svg.dart';
import 'package:adminrocket/core/ext.dart';
import 'package:adminrocket/view/blocs/service/service_bloc.dart';
import 'package:adminrocket/view/widgets/choose_custom/custom_checklist.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:intl/intl.dart';

class ContainerMgtService extends StatelessWidget {
  final String id;
  final String service;
  final int price;
  final int minute;
  final Set<String> serviceIds;
  final bool isSelectionMode;
  final bool readOnly;
  final void Function() onLongPress;
  final void Function() onTap;
  final void Function() onTapEdit;

  const ContainerMgtService({
    super.key,
    required this.id,
    required this.service,
    required this.price,
    required this.minute,
    required this.serviceIds,
    required this.isSelectionMode,
    required this.readOnly,
    required this.onLongPress,
    required this.onTap,
    required this.onTapEdit,
  });

  @override
  Widget build(BuildContext context) {
    bool isSelected = serviceIds.contains(id);

    return GestureDetector(
      onLongPress: readOnly ? null : onLongPress,
      onTap: readOnly ? null : onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 4),
        height: 60,
        width: MediaQuery.of(context).size.width - 24,
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: isSelected 
          ? CustomColors.primaryColor.withValues(alpha: 0.3) 
          : Colors.transparent,
          borderRadius: BorderRadius.circular(12)
        ),
        child: Row(  
          children: [
            isSelectionMode ? CustomChecklist(
              id: id, 
              selectedIds: serviceIds, 
              onChanged: (val) {
                context.read<ServiceBloc>().add(ServiceEvent.onServiceIdsChange(id: val));
              }
            ) : const SizedBox.shrink(),
            AnimatedPadding(
              duration: const Duration(milliseconds: 300),
              padding: isSelectionMode ? const EdgeInsets.only(left: 20) : EdgeInsets.zero,
              child: Column(  
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text.rich(
                    TextSpan(  
                      children: [
                        TextSpan(  
                          text: service,
                          style: const TextStyle(  
                            color: Colors.black,
                            fontWeight: FontWeight.normal,
                            fontSize: 14
                          )
                        ),
                        TextSpan(  
                          text: ' (Rp ${NumberFormat("#,###", "id_ID").format(price)})',
                          style: const TextStyle(  
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                            fontSize: 14
                          )
                        ),
                      ]
                    )
                  ),
                  0.height4,
                  Text.rich(
                    TextSpan(  
                      children: [
                        const TextSpan(  
                          text: 'Time Estimate: ',
                          style: TextStyle(  
                            color: Colors.black,
                            fontWeight: FontWeight.normal,
                            fontSize: 14
                          )
                        ),
                        TextSpan(  
                          text: '+$minute Menit',
                          style: const TextStyle(  
                            color: Colors.black,
                            fontWeight: FontWeight.normal,
                            fontSize: 14
                          )
                        ),
                      ]
                    )
                  ),
                ],
              ),
            ),
            const Spacer(flex: 1),
            if(!readOnly) GestureDetector(
              onTap: onTapEdit,
              child: Container(  
                height: 30,
                width: 30,
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border.all(  
                    color: CustomColors.primaryColor,
                    width: 1
                  ),
                  borderRadius: BorderRadius.circular(8)
                ),
                child: Center(  
                  child: SvgPicture.asset(
                    CustomSvg.pencil,
                    height: 14,
                    width: 14,
                  ),
                )
              ),
            )
          ],
        ),
      ),
    );
  }
}