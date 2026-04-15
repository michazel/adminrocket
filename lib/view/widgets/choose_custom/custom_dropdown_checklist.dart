import 'package:adminrocket/core/custom/custom_colors.dart';
import 'package:adminrocket/core/custom/custom_svg.dart';
import 'package:adminrocket/core/ext.dart';
import 'package:adminrocket/model/service/service.dart';
import 'package:adminrocket/view/widgets/choose_custom/custom_checklist.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class CustomDropdownChecklist extends StatefulWidget {
  final String id;
  final Set<String> selectedIds;
  final Function(String value) onChanged;
  final List<Service> items;
  final String title;

  const CustomDropdownChecklist({
    super.key,
    required this.id,
    required this.selectedIds,
    required this.onChanged,
    required this.items,
    required this.title,
  });

  @override
  State<CustomDropdownChecklist> createState() => _CustomDropdownChecklistState();
}

class _CustomDropdownChecklistState extends State<CustomDropdownChecklist> {
  bool isOpen = false;

  @override
  Widget build(BuildContext context) {
    final bool selected = widget.selectedIds.contains(widget.id);

    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Column(
        children: [
          GestureDetector(
            onTap: () {
              widget.onChanged(widget.id);
            },
            child: Container(
              height: 35,
              width: MediaQuery.of(context).size.width - 24,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                borderRadius: isOpen
                ? const BorderRadius.only(
                  topLeft: Radius.circular(8),
                  topRight: Radius.circular(8),
                ) : BorderRadius.circular(8),
                color: selected 
                  ? CustomColors.primaryColor.withValues(alpha: 0.45)
                  : Colors.white,
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  CustomChecklist(  
                    id: widget.id,
                    selectedIds: widget.selectedIds,
                    onChanged: (val) => widget.onChanged(val),
                  ),
                  0.width8,
                  Text(  
                    widget.title,
                    style: const TextStyle(  
                      fontSize: 14,
                      color: Colors.black,
                      fontWeight: FontWeight.bold
                    )
                  ),
                  const Spacer(flex: 1),
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        isOpen = !isOpen;
                      });
                    },
                    child: Container(
                      height: 35,
                      width: 35,
                      color: Colors.transparent,
                      child: Center(
                        child: SvgPicture.asset(
                          isOpen
                            ? CustomSvg.arrowUp
                            : CustomSvg.arrowDown,
                          height: 8,
                          width: 8,
                        ),
                      ),
                    ),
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
            decoration: BoxDecoration(
              color: selected 
              ? CustomColors.primaryColor.withValues(alpha: 0.2)
              : Colors.white,
              border: selected ? null : const Border(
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
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(8),
                bottomRight: Radius.circular(8),
              ),
            ),
            child: isOpen
            ? SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: widget.items.map((e) {
                  return Container(
                    height: 40,
                    alignment: Alignment.centerLeft,
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    child: Text(
                      '• ${e.name}',
                      style: const TextStyle(
                        fontSize:14, 
                        fontWeight: FontWeight.normal
                      ),
                    ),
                  );
                }).toList(),
              ),
            ) : null,
          ),
        ],
      ),
    );
  }
}
