import 'package:adminrocket/core/custom/custom_svg.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:adminrocket/core/custom/custom_colors.dart';

class CustomChecklist<T> extends StatelessWidget {
  final T id; 
  final Set<T> selectedIds;
  final ValueChanged<T> onChanged;
  final Color selectedColor;
  final Color unselectedColor;

  const CustomChecklist({
    super.key,
    required this.id,
    required this.selectedIds,
    required this.onChanged,
    this.selectedColor = CustomColors.primaryColor,
    this.unselectedColor = CustomColors.grey,
  });

  @override
  Widget build(BuildContext context) {
    final bool selected = selectedIds.contains(id);

    return GestureDetector(
      onTap: () => onChanged(id),
      child: Container(  
        height: 17,
        width: 17,
        margin: const EdgeInsets.only(top: 4),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(4),
          color: selected ? Colors.red.withValues(alpha: 0.5) : Colors.white,
          border: Border.all(
            color: selected ? selectedColor : unselectedColor,
            width: 1
          )
        ),
        child: selected ? Padding(
          padding: const EdgeInsets.all(1),
          child: SvgPicture.asset(
            CustomSvg.redCheck,
          ),
        ) : null
      ),
    );
  }
}