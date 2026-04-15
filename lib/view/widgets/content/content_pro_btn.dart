import 'package:adminrocket/core/custom/custom_colors.dart';
import 'package:adminrocket/core/ext.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class ContentProBtn extends StatelessWidget {
  final String icon;
  final String text;

  const ContentProBtn({
    super.key,
    required this.icon,
    required this.text
  });

  @override
  Widget build(BuildContext context) {
    return Row(  
      children: [
        0.width24,
        SvgPicture.asset(
          icon,
          height: 20,
          width: 20,
        ),
        0.width12,
        Text(  
          text,
          style: const TextStyle(  
            fontSize: 14,
            color: Colors.black
          )
        ),
        const Spacer(flex: 1),
        const Icon(  
          Icons.arrow_forward_ios_rounded,
          color: CustomColors.grey,
          size: 12,
        ),
        24.width24
      ],
    );
  }
}