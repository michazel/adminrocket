import 'package:adminrocket/core/app_route/app_route.gr.dart';
import 'package:adminrocket/core/custom/custom_colors.dart';
import 'package:adminrocket/core/custom/custom_svg.dart';
import 'package:adminrocket/core/ext.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:intl/intl.dart';

class ContainerFinance extends StatelessWidget {
  final String paymentMethod;
  final int price;
  final String name;
  final String date;
  final String time;
  final String type;

  const ContainerFinance({
    super.key,
    required this.paymentMethod,
    required this.price,
    required this.name,
    required this.date,
    required this.time,
    required this.type,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        context.pushRoute(DetailEditFinanceRoute(
          type: type,
        ));
      },
      child: Container(  
        width: MediaQuery.of(context).size.width - 24,
        padding: const EdgeInsets.all(12),
        margin: const EdgeInsets.only(bottom: 8),
        decoration: BoxDecoration(
          color: CustomColors.semiWhite,
          borderRadius: BorderRadius.circular(12)
        ),
        child: Row(  
          children: [
            Container(  
              width: 35,
              height: 35,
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
            Expanded(
              child: Column(  
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(  
                    '$date | $time',
                    style: const TextStyle(  
                      fontSize: 12,
                      fontWeight: FontWeight.w200,
                      color: Colors.black,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  0.height4,
                  Text(  
                    name,
                    style: const TextStyle(  
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: Colors.black
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            0.width16,
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(  
                  'Rp ${NumberFormat("#,###", "id_ID").format(price)}',
                  style: const TextStyle(  
                    fontSize: 12,
                    color: CustomColors.green,
                    fontWeight: FontWeight.bold
                  )
                ),
                0.height4,
                Text(  
                  paymentMethod,
                  style: const TextStyle(  
                    fontSize: 12,
                    fontWeight: FontWeight.normal,
                    color: Colors.black,
                  ),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}