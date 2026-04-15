import 'package:adminrocket/core/custom/custom_colors.dart';
import 'package:adminrocket/core/custom/custom_svg.dart';
import 'package:adminrocket/core/ext.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:intl/intl.dart';

class ContinerFinanceRecap extends StatelessWidget {
  final String paymentMethod;
  final int price;
  final void Function() onTap;
  final bool isSelected;

  const ContinerFinanceRecap({
    super.key,
    required this.paymentMethod,
    required this.price,
    required this.onTap,
    required this.isSelected
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(  
        height: 70,
        width: (MediaQuery.of(context).size.width - 24 - 8) / 2,
        decoration: BoxDecoration(
          color: isSelected ? CustomColors.primaryColor.withValues(alpha: 0.1) : CustomColors.semiWhite,
          borderRadius: BorderRadius.circular(12)
        ),
        child: Row(  
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(  
              height: 32,
              width: 32,
              decoration: BoxDecoration(
                color: paymentMethod == 'M-Banking' 
                  ? const Color.fromRGBO(155, 81, 244, 0.2) : paymentMethod == 'Cash'
                  ? const Color.fromRGBO(39, 174, 96, 0.2) : paymentMethod == 'QRIS' 
                  ? const Color.fromRGBO(240, 240, 240, 1) : const Color.fromRGBO(0, 191, 166, 0.2),
                shape: BoxShape.circle
              ),
              child: Center(  
                child: SvgPicture.asset(
                  paymentMethod == 'M-Banking' ? CustomSvg.mbanking
                  : paymentMethod == 'Cash' ? CustomSvg.cash 
                  : paymentMethod == 'QRIS' ? CustomSvg.qris : CustomSvg.ewallet,
                  width: 20,
                  height: 20,
                )
              )
            ),
            0.width8,
            Column(  
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(  
                  paymentMethod,
                  style: const TextStyle(  
                    fontSize: 14,
                    color: Colors.black,
                    fontWeight: FontWeight.normal
                  )
                ),
                0.height4,
                Text(  
                  'Rp ${NumberFormat("#,###", "id_ID").format(price)}',
                  style: const TextStyle(  
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: CustomColors.green
                  )
                )
              ],
            )
          ],
        )
      ),
    );
  }
}