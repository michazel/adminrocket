import 'package:adminrocket/core/custom/custom_colors.dart';
import 'package:adminrocket/core/ext.dart';
import 'package:adminrocket/view/widgets/overlays/show_time.dart';
import 'package:flutter/material.dart';

class ContainerTime extends StatelessWidget {
  final String time;
  final double width;
  final void Function(DateTime?)? onTap;

  const ContainerTime({
    super.key,
    required this.time,
    required this.onTap,
    this.width = 100
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap != null ? () {
        showTime(
          context, 
          isAllTime: true,
          onTap: (time) => onTap!(time)
        );
      } : null,
      child: Container(  
        height: 40,
        width: width,
        padding: const EdgeInsets.symmetric(horizontal: 8),
        decoration: BoxDecoration(  
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: const Color.fromRGBO(243, 243, 243, 1),
            width: 2
          )
        ),
        child: Row(  
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.access_time_filled_rounded,
              color: CustomColors.darkGrey,
              size: 14
            ),
            0.width8,
            Text(  
              time,
              style: const TextStyle(  
                color: CustomColors.darkGrey,
                fontWeight: FontWeight.normal
              )
            )
          ],
        )
      ),
    );
  }
}