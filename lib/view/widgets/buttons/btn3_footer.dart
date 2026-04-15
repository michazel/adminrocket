import 'package:adminrocket/core/custom/custom_colors.dart';
import 'package:adminrocket/core/ext.dart';
import 'package:adminrocket/view/widgets/buttons/btn.dart';
import 'package:flutter/material.dart';

class Btn3Footer extends StatelessWidget {
  final Set<String> selectedIds;
  final bool condition;
  final String text1;
  final String text2;
  final String text3;
  final Color backgroundColor1;
  final Color backgroundColor2;
  final Color backgroundColor3;
  final Color textColor1;
  final Color textColor2;
  final Color textColor3;
  final Color? borderColor1;
  final Color? borderColor2;
  final Color? borderColor3;
  final void Function()? onTap1;
  final void Function()? onTap2;
  final void Function()? onTap3;
  final Widget? child;

  const Btn3Footer({
    super.key,
    this.selectedIds = const {},
    required this.condition,
    required this.text1, 
    required this.text2, 
    required this.text3, 
    required this.backgroundColor1, 
    required this.backgroundColor2, 
    required this.backgroundColor3, 
    required this.textColor1, 
    required this.textColor2, 
    required this.textColor3, 
    this.borderColor1, 
    this.borderColor2, 
    this.borderColor3, 
    required this.onTap1, 
    required this.onTap2,
    required this.onTap3,
    this.child
  });

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.bottomCenter,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        width: MediaQuery.of(context).size.width,
        height: condition ? (selectedIds.isNotEmpty ? 157 : 150) : 90,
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
            child: condition ?  Column(  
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
                if(selectedIds.isNotEmpty) 0.height8,
                Btn(
                  width: MediaQuery.of(context).size.width - 24,
                  colorBtn: backgroundColor1,
                  text: text1,
                  textColor: textColor1,
                  fontSize: 12,
                  borderBtn: borderColor1 != null ? Border.all(
                    color: borderColor1!,
                    width: 1
                  ) : null,
                  borderRadius: BorderRadius.circular(8),
                  onTap: onTap1,
                  child: child,
                ),
                0.height8,
                Btn(
                  width: MediaQuery.of(context).size.width - 24,
                  colorBtn: backgroundColor2,
                  text: text2,
                  textColor: textColor2,
                  fontSize: 12,
                  borderBtn: borderColor2 != null ? Border.all(
                    color: borderColor2!,
                    width: 1
                  ) : null,
                  borderRadius: BorderRadius.circular(8),
                  onTap: onTap2,
                  child: child,
                ),
                0.height12
              ],
            ) : Padding(
              padding: const EdgeInsets.symmetric(vertical: 22),  
              child: Btn(
                width: MediaQuery.of(context).size.width - 24,
                colorBtn: backgroundColor3,
                text: text3,
                textColor: textColor3,
                fontSize: 12,
                borderBtn: borderColor3 != null ? Border.all(
                  color: borderColor3!,
                  width: 1
                ) : null,
                borderRadius: BorderRadius.circular(8),
                onTap: onTap3,
                child: child,
              ),
            )
          ),
        )
      )
    );
  }
}