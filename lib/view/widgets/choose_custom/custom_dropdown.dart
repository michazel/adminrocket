import 'package:adminrocket/core/custom/custom_svg.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:adminrocket/core/custom/custom_colors.dart';

class CustomDropdown<T> extends StatefulWidget {
  final T? selectedItem;
  final Function(T value) onChanged;
  final List<T> items;
  final String hint;
  final String? icon;
  final String Function(T value) itemLabel; 

  const CustomDropdown({
    super.key,
    required this.selectedItem,
    required this.onChanged,
    required this.items,
    required this.itemLabel,
    required this.hint,
    this.icon
  });

  @override
  State<CustomDropdown<T>> createState() => _CustomDropdownState<T>();
}

class _CustomDropdownState<T> extends State<CustomDropdown<T>> {
  bool isOpen = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        GestureDetector(
          onTap: () {
            setState(() {
              isOpen = !isOpen;
            });
          },
          child: Container(
            height: 35,
            width: MediaQuery.of(context).size.width - 24,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            decoration: BoxDecoration(
              border: Border.all(
                color: const Color.fromRGBO(213, 213, 213, 1),
                width: 0.5,
              ),
              borderRadius: isOpen
                  ? const BorderRadius.only(
                      topLeft: Radius.circular(8),
                      topRight: Radius.circular(8),
                    )
                  : BorderRadius.circular(8),
              color: Colors.white,
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                if(widget.icon != null) SvgPicture.asset(
                  widget.icon!,
                  height: 18,
                  width: 18,
                  colorFilter: widget.selectedItem != null
                      ? const ColorFilter.mode(
                          CustomColors.primaryColor, BlendMode.srcIn)
                      : null,
                ),
                const Spacer(flex: 1),
                Text(
                  widget.selectedItem != null
                      ? widget.itemLabel(widget.selectedItem as T)
                      : widget.hint,
                  style: const TextStyle(fontSize: 12),
                ),
                const Spacer(flex: 1),
                SvgPicture.asset(
                  isOpen
                    ? CustomSvg.arrowUp
                    : CustomSvg.arrowDown,
                  height: 8,
                  width: 8,
                ),
              ],
            ),
          ),
        ),
        AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOut,
          height: isOpen ? (widget.items.length * 41).toDouble() : 0,
          width: MediaQuery.of(context).size.width - 24,
          decoration: const BoxDecoration(
            color: Colors.white,
            border: Border(
              bottom: BorderSide(
                color: Color.fromRGBO(213, 213, 213, 1),
                width: 0.5,
              ),
              left: BorderSide(
                color: Color.fromRGBO(213, 213, 213, 1),
                width: 0.5,
              ),
              right: BorderSide(
                color: Color.fromRGBO(213, 213, 213, 1),
                width: 0.5,
              ),
            ),
            borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(8),
              bottomRight: Radius.circular(8),
            ),
          ),
          child: isOpen
          ? SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: widget.items.map((e) {
                  return InkWell(
                    onTap: () {
                      setState(() {
                        isOpen = false;
                      });
                      widget.onChanged(e);
                    },
                    child: Container(
                      height: 40,
                      alignment: Alignment.center,
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      child: Text(
                        widget.itemLabel(e), 
                        style: const TextStyle(
                            fontSize: 14, fontWeight: FontWeight.bold),
                      ),
                    ),
                  );
                }).toList(),
              ),
            )
          : null,
        ),
      ],
    );
  }
}
