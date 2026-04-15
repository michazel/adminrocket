import 'package:flutter/material.dart';
import 'package:adminrocket/core/custom/custom_colors.dart';

class CustomRadio<T> extends StatelessWidget {
  final T id;
  final T? groupValue;
  final ValueChanged<T> onChanged;
  final Color selectedColor;
  final Color unselectedColor;

  const CustomRadio({
    super.key,
    required this.id,
    required this.groupValue,
    required this.onChanged,
    this.selectedColor = CustomColors.primaryColor,
    this.unselectedColor = CustomColors.grey,
  });

  @override
  Widget build(BuildContext context) {
    bool selected = id == groupValue;

    return GestureDetector(
      onTap: () => onChanged(id),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 20,
            height: 20,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: selected ? Colors.red.withValues(alpha: 0.5) : Colors.white,
              border: Border.all(
                color: selected ? selectedColor : unselectedColor,
                width: 1,
              ),
            ),
            child: selected
                ? Center(
                    child: Container(
                      width: 10,
                      height: 10,
                      decoration: BoxDecoration(
                        color: selectedColor,
                        shape: BoxShape.circle,
                      ),
                    ),
                  )
                : null,
          ),
        ],
      ),
    );
  }
}
