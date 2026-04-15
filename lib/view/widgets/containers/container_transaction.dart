import 'package:adminrocket/core/app_route/app_route.gr.dart';
import 'package:adminrocket/core/custom/custom_svg.dart';
import 'package:adminrocket/core/util.dart';
import 'package:adminrocket/model/appt/appt.dart';
import 'package:adminrocket/model/shop/shop.dart';
import 'package:adminrocket/view/widgets/addition/dotted_line.dart';
import 'package:adminrocket/view/widgets/buttons/btn_order_finished.dart';
import 'package:adminrocket/view/widgets/buttons/btn_payment_done.dart';
import 'package:adminrocket/view/widgets/buttons/btn_print.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:intl/intl.dart';
import 'package:adminrocket/core/ext.dart';

class ContainerTransaction extends StatelessWidget {
  final Appt appt;
  final Shop shop;
  
  const ContainerTransaction({
    super.key,
    required this.appt,
    required this.shop
  });

  @override
  Widget build(BuildContext context) {
    return Container(  
      width: MediaQuery.of(context).size.width - 24,
      height: appt.statusAppt == 'Dalam Process' || appt.statusAppt == 'Berhasil' ? 158 : 85,
      decoration: BoxDecoration(  
        borderRadius: BorderRadius.circular(20),
        color: const Color.fromRGBO(249, 249, 249, 1)
      ),
      child: Column(
        children: [
          GestureDetector(
            onTap: () {
              context.pushRoute(DetailTransactionRoute(
                appt: appt,
                shop: shop
              ));
            },
            child: Container(  
              width: MediaQuery.of(context).size.width - 24,
              height: 85,
              color: Colors.transparent,
              child: Column(  
                children: [
                  0.height12,
                  Row(  
                    children: [
                      0.width12,
                      Container(  
                        width: 35,
                        height: 35,
                        decoration: BoxDecoration(  
                          color: appt.paymentMethod == 'M-Banking' 
                            ? const Color.fromRGBO(155, 81, 244, 0.2) : appt.paymentMethod == 'Cash'
                            ? const Color.fromRGBO(39, 174, 96, 0.2) : appt.paymentMethod == 'QRIS' 
                            ? const Color.fromRGBO(240, 240, 240, 1) : const Color.fromRGBO(0, 191, 166, 0.2),
                          shape: BoxShape.circle
                        ),
                        child: Center(  
                          child: SvgPicture.asset(
                            appt.paymentMethod == 'M-Banking' ? CustomSvg.mbanking
                            : appt.paymentMethod == 'Cash' ? CustomSvg.cash 
                            : appt.paymentMethod == 'QRIS' ? CustomSvg.qris : CustomSvg.ewallet,
                            width: 20,
                            height: 20,
                          )
                        )
                      ),
                      0.width16,
                      Expanded(
                        child: Column(  
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text.rich(
                              TextSpan(  
                                children: [
                                  TextSpan(  
                                    text: appt.car?.brand ?? '',
                                    style: const TextStyle(  
                                      fontWeight: FontWeight.bold
                                    ),
                                  ),
                                  TextSpan(  
                                    text: " | ${appt.car?.plate ?? ''}"
                                  )
                                ]
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            Text(  
                              appt.services!.map((s) => s.name).join(', '),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            Text.rich(
                              TextSpan(  
                                children: [
                                  const TextSpan(  
                                    text: 'Booking : ',
                                    style: TextStyle(  
                                      fontWeight: FontWeight.bold
                                    )
                                  ),
                                  TextSpan(  
                                    text: buildTimeRange(appt.slotKeys!)
                                  )
                                ]
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ),
                      ),
                      0.width16,
                      Column(  
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(  
                            "Rp. ${NumberFormat("#,###", "id_ID").format(appt.totalPrice)}",
                            style: TextStyle(  
                              fontWeight: FontWeight.bold,
                              color: appt.statusAppt == 'Berhasil'
                                ? const Color.fromRGBO(21, 146, 26, 1)
                                : appt.statusAppt == 'Dalam Process'
                                  ? Colors.orange
                                  : const Color.fromRGBO(186, 22, 22, 1),
                            )
                          ),
                          Text(  
                              appt.paymentMethod ?? ''
                            ),
                          // appt.paymentMethod == "Cash" ? 
                          // const SizedBox.shrink() : Text(  
                          //   "(${appt.paymentName})"
                          // )
                        ],
                      ),
                      0.width12,
                    ]
                  ),
                ],
              )
            ),
          ),
          appt.statusAppt == 'Dalam Process' ? Expanded(
            child: Column(  
              children: [
                const DottedLine(),
                0.height12,
                Row(  
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    BtnPrint(
                      height: 40,
                      appt: appt,
                      shop: shop
                    ),
                    0.width8,
                    BtnOrderFinished(
                      height: 40,
                      appt: appt
                    ),
                    0.width12
                  ],
                ),
                0.height12
              ]
            ),
          ) : appt.statusPayment == 'settlement' ? Expanded(  
            child: Column(  
              children: [
                const DottedLine(),
                0.height12,
                Row(  
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    BtnPrint(  
                      height: 40,
                      appt: appt,
                      shop: shop
                    ),
                    0.height12
                  ],
                ),
                12.height12
              ],
            ),
          ) : appt.statusAppt == 'Berhasil' ? Expanded(  
            child: Column(  
              children: [
                const DottedLine(),
                0.height12,
                Row(  
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    BtnPrint(  
                      height: 40,
                      appt: appt,
                      shop: shop
                    ),
                    0.width8,
                    BtnPaymentDone(  
                      height: 40,
                      apptId: appt.id ?? ''
                    ),
                    0.height12
                  ],
                ),
                12.height12
              ],
            )
          ) : const SizedBox.shrink()
        ]
      )
    );
  }
}