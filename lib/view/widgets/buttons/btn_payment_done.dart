import 'package:adminrocket/core/custom/custom_colors.dart';
import 'package:adminrocket/view/widgets/buttons/btn.dart';
import 'package:adminrocket/view/widgets/overlays/show_payment_done.dart';
import 'package:flutter/material.dart';

class BtnPaymentDone extends StatelessWidget {
  final double? width;
  final double? height;
  final String apptId;

  const BtnPaymentDone({
    super.key,
    this.width,
    this.height,
    required this.apptId
  });

  @override
  Widget build(BuildContext context) {
    return Btn( 
      width: width,
      height: height,
      colorBtn: CustomColors.green,
      text: 'Sudah Bayar',
      textColor: Colors.white,
      fontSize: 12,
      borderRadius: BorderRadius.circular(12),
      onTap: () {
        showPaymentDone(context, apptId);
      },
    );
  }
}