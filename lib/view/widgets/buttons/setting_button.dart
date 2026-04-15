import 'package:adminrocket/core/custom/custom_colors.dart';
import 'package:adminrocket/core/ext.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class SettingButton extends StatelessWidget {
  final void Function() onPressed;
  final Color borderColor;
  final String text;
  final String icon;

  const SettingButton({
    super.key,
    required this.onPressed,
    required this.text,
    required this.icon,
    required this.borderColor,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 50,
      child: ElevatedButton(  
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.white,
          overlayColor: Colors.transparent,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
            side: BorderSide(
              color: borderColor,  
              width: 0.5,
            ),
          ),
        ).copyWith(
          elevation: WidgetStateProperty.resolveWith<double> (
            (states) {
              if (states.contains(WidgetState.pressed)) return 0;
              return 0;
            }
          ),
        ),
        child: Row(  
          children: [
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
          ],
        )
      ),
    );
  }
}