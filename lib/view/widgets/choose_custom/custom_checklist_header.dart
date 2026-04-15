import 'package:adminrocket/core/custom/custom_svg.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:adminrocket/core/custom/custom_colors.dart';

class CustomChecklistHeader extends StatelessWidget {
  final Set<String> selectedIds;
  final void Function() onTap;
  final Color selectedColor;
  final int totalData;

  const CustomChecklistHeader({
    super.key,
    required this.selectedIds,
    required this.onTap,
    this.selectedColor = CustomColors.primaryColor,
    required this.totalData
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(  
        height: 17,
        width: 17,
        margin: const EdgeInsets.only(top: 4),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(4),
          color: selectedColor.withValues(alpha: 0.3),
          border: Border.all(
            color: selectedColor,
            width: 1
          )
        ),
        child: totalData == selectedIds.length ? Padding(
          padding: const EdgeInsets.all(1),
          child: SvgPicture.asset(
            CustomSvg.redCheck,
          ),
        ) : Center(  
          child: Container(  
            height: 2,
            width: 10,
            color: selectedColor.withValues(alpha: 0.3)
          )
        )
      ),
    );
  }
}