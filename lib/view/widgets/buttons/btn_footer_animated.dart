import 'package:adminrocket/core/custom/custom_colors.dart';
import 'package:adminrocket/core/ext.dart';
import 'package:adminrocket/view/widgets/buttons/btn.dart';
import 'package:flutter/material.dart';

class BtnFooterAnimated extends StatelessWidget {
  final Set<String> selectedIds;
  final String text;
  final Color backgroundColor;
  final Color textColor;
  final Color? borderColor;
  final void Function() onTap;
  final Widget? child;

  const BtnFooterAnimated({
    super.key, 
    this.selectedIds = const {}, 
    required this.text, 
    required this.backgroundColor,  
    required this.textColor,  
    this.borderColor, 
    required this.onTap, 
    this.child
  });

  @override
  Widget build(BuildContext context) {
    final isSelectionMode = selectedIds.isNotEmpty;

    return Align(
      alignment: Alignment.bottomCenter,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        width: MediaQuery.of(context).size.width,
        height: isSelectionMode ? (selectedIds.isNotEmpty ? 90 : 83) : 0,
        decoration: const BoxDecoration(
          color: Colors.white,
          border: Border(  
            top: BorderSide(
              color: CustomColors.grey,
              width: 0.5
            )
          )
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: SingleChildScrollView(
            physics: const NeverScrollableScrollPhysics(),
            child: Column(  
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                0.height12,
                if(selectedIds.isNotEmpty) Text(  
                  '${selectedIds.length} dipilih',
                  style: const TextStyle(  
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Colors.black
                  ),
                ),
                0.height8,
                Btn(
                  width: MediaQuery.of(context).size.width - 24,
                  colorBtn: backgroundColor,
                  text: text,
                  textColor: textColor,
                  fontSize: 12,
                  borderRadius: BorderRadius.circular(8),
                  borderBtn: borderColor != null ? Border.all(
                    color: borderColor!,
                    width: 1
                  ) : null,
                  onTap: onTap,
                  child: child
                ),
                0.height12
              ],
            ),
          ),
        )
      ),
    );
  }
}