import 'package:flutter/material.dart';
import 'package:adminrocket/core/custom/custom_colors.dart';

class ContainerMenu extends StatelessWidget {
  final String menu;
  final String type;
  final double? width;
  final void Function(bool) onSelected;

  const ContainerMenu({
    super.key,
    required this.menu,
    required this.type,
    required this.onSelected,
    this.width
  });

  @override
  Widget build(BuildContext context) {
    return Theme(
      data: Theme.of(context).copyWith(
        splashColor: Colors.transparent,
        highlightColor: Colors.transparent,
      ),
      child: ChoiceChip( 
        labelPadding: width != null 
        ? EdgeInsets.symmetric(horizontal: width != null ? width! : 0)
        : null,
        label: Text(  
          menu,
          style: TextStyle(  
            color: type == menu ? Colors.white : Colors.black,
          )
        ),
        selected: type == menu,
        onSelected: onSelected,
        selectedColor: CustomColors.primaryColor,
        backgroundColor: const Color.fromRGBO(240, 240, 240, 1),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: const BorderSide(color: Colors.transparent),
        ),
        showCheckmark: false,
      ),
    );
  }
}