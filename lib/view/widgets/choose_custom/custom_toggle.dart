import 'package:adminrocket/core/custom/custom_colors.dart';
import 'package:flutter/material.dart';

class CustomToggle extends StatelessWidget {
  final String id;
  final Set<String> selectedIds;
  final bool? isActive;
  final void Function(bool) onChange;

  const CustomToggle({
    super.key,
    required this.id,
    required this.selectedIds,
    this.isActive,
    required this.onChange
  });

  @override
  Widget build(BuildContext context) {
    final bool isOn = isActive != null ? isActive! : selectedIds.contains(id);

    return GestureDetector(
      onTap: () => onChange(isActive != null ? !isActive! : isOn),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
        width: 40,
        height: 25,
        padding: const EdgeInsets.symmetric(horizontal: 2),
        decoration: BoxDecoration(
          color: isOn ? CustomColors.primaryColor : CustomColors.darkGrey.withValues(alpha: 0.5),
          borderRadius: BorderRadius.circular(40),
        ),
        child: Stack(
          alignment: Alignment.center,
          children: [
            Align(
              alignment: isOn ? Alignment.centerLeft : Alignment.centerRight,
              child: isOn ? Padding(
                padding: const EdgeInsets.only(left: 6),
                child: Container(  
                  width: 1,
                  height: 10,
                  color: Colors.white
                ),
              ) : Padding(
                padding: const EdgeInsets.only(right: 2),
                child: Container(  
                  width: 10,
                  height: 10,
                  decoration: BoxDecoration(
                    color: Colors.transparent,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: Colors.white,
                      width: 1
                    )
                  ),
                ),
              ),
            ),
            AnimatedAlign(
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeInOut,
              alignment:
                  isOn ? Alignment.centerRight : Alignment.centerLeft,
              child: Container(
                width: 20,
                height: 20,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}