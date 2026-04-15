import 'package:adminrocket/core/custom/custom_colors.dart';
import 'package:adminrocket/core/ext.dart';
import 'package:adminrocket/view/widgets/buttons/btn.dart';
import 'package:flutter/material.dart';

class Btn2Footer extends StatelessWidget {
  final Set<String> selectedIds;
  final String text1;
  final String text2;
  final Color backgroundColor1;
  final Color backgroundColor2;
  final Color textColor1;
  final Color textColor2;
  final Color? borderColor1;
  final Color? borderColor2;
  final void Function() onTap1;
  final void Function() onTap2;
  final Widget? child;

  const Btn2Footer({
    super.key, 
    this.selectedIds = const {}, 
    required this.text1, 
    required this.text2, 
    required this.backgroundColor1, 
    required this.backgroundColor2, 
    required this.textColor1, 
    required this.textColor2, 
    this.borderColor1, 
    this.borderColor2, 
    required this.onTap1, 
    required this.onTap2,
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
        height: isSelectionMode ? (selectedIds.isNotEmpty ? 157 : 150) : 0,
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
                  colorBtn: backgroundColor1,
                  text: text1,
                  textColor: textColor1,
                  fontSize: 12,
                  borderRadius: BorderRadius.circular(8),
                  borderBtn: borderColor1 != null ? Border.all(
                    color: borderColor1!,
                    width: 1
                  ) : null,
                  onTap: onTap1,
                  child: child
                ),
                0.height8,
                Btn(
                  width: MediaQuery.of(context).size.width - 24,
                  colorBtn: backgroundColor2,
                  text: text2,
                  textColor: textColor2,
                  fontSize: 12,
                  borderRadius: BorderRadius.circular(8),
                  borderBtn: borderColor2 != null ? Border.all(
                    color: borderColor2!,
                    width: 1
                  ) : null,
                  onTap: onTap2,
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