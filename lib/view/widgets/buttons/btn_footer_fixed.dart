import 'package:adminrocket/core/custom/custom_colors.dart';
import 'package:adminrocket/view/widgets/buttons/btn.dart';
import 'package:flutter/material.dart';

class BtnFooterFixed extends StatelessWidget {
  final String text;
  final Color backgroundColor;
  final Color textColor;
  final Color? borderColor;
  final void Function()? onTap;
  final Widget? child;

  const BtnFooterFixed({
    super.key,
    required this.text,
    required this.backgroundColor,
    required this.textColor,
    this.borderColor,
    this.onTap,
    this.child
  });

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.bottomCenter,
      child: Container(  
        width: MediaQuery.of(context).size.width,
        height: 90,
        decoration: const BoxDecoration(
          color: Colors.white,
          border: Border(  
            top: BorderSide(
              color: CustomColors.grey,
              width: 0.5
            )
          )
        ),
        child: Center(  
          child: Btn(  
            width: MediaQuery.of(context).size.width - 24,
            onTap: onTap,
            colorBtn: backgroundColor,
            text: text,
            textColor: textColor,
            fontSize: 12,
            borderBtn: borderColor != null ? Border.all(
              color: borderColor!,
              width: 1
            ) : null,
            borderRadius: BorderRadius.circular(8),
            child: child
          ),
        )
      ),
    );
  }
}