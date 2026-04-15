import 'package:adminrocket/core/custom/custom_colors.dart';
import 'package:flutter/material.dart';

class CustomSlide extends StatelessWidget {
  final int selectedIndex;
  final List<String> items;
  final double fontSize;
  final void Function(int) onChange;

  const CustomSlide({
    super.key,
    required this.selectedIndex,
    required this.items,
    required this.fontSize,
    required this.onChange
  });

  @override
  Widget build(BuildContext context) {
    final double width = MediaQuery.of(context).size.width - 48;
    final double itemWidth = width / items.length;

    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: Colors.grey.shade200,
        borderRadius: BorderRadius.circular(30),
      ),
      width: width,
      height: 50,
      child: Stack(
        children: [
          AnimatedAlign(
            alignment: Alignment(
              (selectedIndex / (items.length - 1)) * 2 - 1, 
              0,
            ),
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeInOut,
            child: Container(
              width: itemWidth - 8,
              height: 42,
              decoration: BoxDecoration(
                color: CustomColors.primaryColor,
                borderRadius: BorderRadius.circular(30),
              ),
            ),
          ),
          Row(
            children: List.generate(items.length, (index) {
              return Expanded(
                child: GestureDetector(
                  onTap: () => onChange(index),
                  child: Container(
                    alignment: Alignment.center,
                    height: 50,
                    color: Colors.transparent,
                    child: Text(
                      items[index],
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: selectedIndex == index ? Colors.white : Colors.black,
                        fontSize: fontSize
                      ),
                    ),
                  ),
                ),
              );
            }),
          ),
        ],
      ),
    );
  }
}
