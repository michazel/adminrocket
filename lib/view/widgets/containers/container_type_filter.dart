import 'package:flutter/material.dart';
import 'package:adminrocket/core/custom/custom_colors.dart';

class ContainerTypeFilter extends StatelessWidget {
  final String menu;
  final String type;
  final void Function(bool) onSelected;

  const ContainerTypeFilter({
    super.key,
    required this.menu,
    required this.type,
    required this.onSelected
  });

  @override
  Widget build(BuildContext context) {
    return Theme(
      data: Theme.of(context).copyWith(
        splashColor: Colors.transparent,
        highlightColor: Colors.transparent,
      ),
      child: ChoiceChip(  
        labelPadding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
        label: Text(  
          menu,
          style: TextStyle(  
            color: type == menu ? Colors.white : CustomColors.grey,
          )
        ),
        selected: type == menu,
        onSelected: onSelected,
        selectedColor: CustomColors.primaryColor,
        backgroundColor: const Color.fromRGBO(240, 240, 240, 1),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: BorderSide(  
            width: 0.5,
            color: type == menu ? CustomColors.primaryColor : CustomColors.grey,
          )
        ),
        showCheckmark: false,
      ),
    );
  }
}