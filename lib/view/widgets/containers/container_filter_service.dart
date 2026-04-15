import 'package:flutter/material.dart';
import 'package:adminrocket/core/custom/custom_colors.dart';

class ContainerFilterService extends StatelessWidget {
  final String menu;
  final Set<String> services;
  final void Function(bool) onSelected;

  const ContainerFilterService({
    super.key,
    required this.menu,
    required this.services,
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
            color: services.contains(menu) ? Colors.white : CustomColors.grey,
          )
        ),
        selected: services.contains(menu),
        onSelected: onSelected,
        selectedColor: CustomColors.primaryColor,
        backgroundColor: const Color.fromRGBO(247, 247, 247, 1),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: BorderSide(  
            width: 0.5,
            color: services.contains(menu) ? CustomColors.primaryColor : CustomColors.grey,
          )
        ),
        showCheckmark: false,
        pressElevation: 0,
        shadowColor: Colors.transparent,
      ),
    );
  }
}