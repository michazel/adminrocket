import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:adminrocket/core/ext.dart';

class Btn extends StatelessWidget {
  final void Function()? onTap;
  final Color? colorBtn;
  final BoxBorder? borderBtn;
  final BorderRadiusGeometry? borderRadius;
  final Object? icon;
  final double? iconSize;
  final Color? iconColor;
  final double? fontSize;
  final Color? textColor;
  final double? height;
  final double? width;
  final bool rightIcon;
  final String text;
  final EdgeInsetsGeometry? padding;
  final Widget? child;

  const Btn({
    super.key,
    required this.onTap,
    required this.text,
    this.colorBtn,
    this.borderBtn,
    this.borderRadius,
    this.icon,
    this.rightIcon = false,
    this.iconSize,
    this.iconColor,
    this.fontSize = 12,
    this.textColor = Colors.black,
    this.height = 48,
    this.width,
    this.padding = const EdgeInsets.symmetric(horizontal: 12),
    this.child
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(  
        width: width,
        height: height,
        padding: padding,
        decoration: BoxDecoration(  
          color: colorBtn,
          border: borderBtn,
          borderRadius: borderRadius
        ),
        child: (icon != null && rightIcon) ? Row(  
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            if(text.isNotEmpty)Text(  
              text,
              style: TextStyle(  
                fontSize: fontSize,
                fontWeight: FontWeight.w700,
                color: textColor,
              ),
            ),
            if(text.isNotEmpty) 0.width4,
            (icon is String) ?
            SvgPicture.asset(
              icon as String,
              height: iconSize,
              width: iconSize,
              colorFilter: (iconColor != null) ? ColorFilter.mode(iconColor!, BlendMode.srcIn) : null,
            ) : Icon(
              icon as IconData,
              size: iconSize,
              color: iconColor
            )
          ],
        ) : (icon != null && !rightIcon) ?
        Row(  
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            (icon is String) ?
            SvgPicture.asset(
              icon as String,
              height: iconSize,
              width: iconSize,
              colorFilter: (iconColor != null) ? ColorFilter.mode(iconColor!, BlendMode.srcIn) : null,
            ) : Icon(
              icon as IconData,
              size: iconSize,
              color: iconColor
            ),
            if(text.isNotEmpty) 0.width4,
            if(text.isNotEmpty) Text(  
              text,
              style: TextStyle(  
                fontSize: fontSize,
                fontWeight: FontWeight.w700,
                color: textColor
              )
            ),
          ],
        ) : Center(
          child: child ?? Text(  
            text,
            style: TextStyle(  
              fontSize: fontSize,
              fontWeight: FontWeight.w700,
              color: textColor,
              decoration: TextDecoration.none,
            )
          ),
        )
      )
    );
  }
}