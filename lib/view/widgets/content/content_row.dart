import 'package:flutter/material.dart';
import 'package:adminrocket/core/custom/custom_colors.dart';

class ContentRow extends StatelessWidget {
  final String title;
  final String content;
  final FontWeight fwContent;
  final Color contentColor;
  final double fontSize;
  final bool isShow;
  final bool isPrint;

  const ContentRow({
    super.key,
    required this.title,
    required this.content,
    required this.fwContent,
    required this.contentColor,
    this.fontSize = 12,
    this.isShow = false,
    this.isPrint = false
  });

  @override
  Widget build(BuildContext context) {
    return Row(  
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        SizedBox(
          width: isShow
          ? (MediaQuery.of(context).size.width - 48 - 48) / 2
          : isPrint ? (384 - 24 - 32) / 2
          : (MediaQuery.of(context).size.width - 24 - 32) / 2,
          child: Text(  
            title,
            style: TextStyle(  
              fontSize: fontSize,
              fontWeight: FontWeight.w300,
              color: CustomColors.darkGrey,
              fontFamily: 'Inter',
              decoration: TextDecoration.none
            ),
            textAlign: TextAlign.left,
          ),
        ),
        SizedBox(
          width: isShow
          ? (MediaQuery.of(context).size.width - 48 - 48) / 2
          : isPrint ? (384 - 24 - 32) / 2
          : (MediaQuery.of(context).size.width - 24 - 32) / 2,
          child: Text(  
            content,
            style: TextStyle(  
              fontSize: fontSize,
              fontWeight: fwContent,
              color: contentColor,
              fontFamily: 'Inter',
              decoration: TextDecoration.none
            ),
            textAlign: TextAlign.right,
          ),
        )
      ]
    );
  }
}