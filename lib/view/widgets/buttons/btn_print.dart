import 'package:adminrocket/core/custom/custom_colors.dart';
import 'package:adminrocket/core/util.dart';
import 'package:adminrocket/model/appt/appt.dart';
import 'package:adminrocket/model/shop/shop.dart';
import 'package:adminrocket/view/widgets/buttons/btn.dart';
import 'package:adminrocket/view/widgets/overlays/show_alert.dart';
import 'package:flutter/material.dart';

class BtnPrint extends StatelessWidget {
  final double? width;
  final double? height;
  final Shop shop;
  final Appt appt;

  const BtnPrint({
    super.key,
    this.width,
    this.height,
    required this.shop,
    required this.appt
  });

  @override
  Widget build(BuildContext context) {
    return Btn( 
      width: width,
      height: height,
      colorBtn: CustomColors.primaryColor,
      text: 'Cetak Struk',
      textColor: Colors.white,
      fontSize: 12,
      borderRadius: BorderRadius.circular(12),
      onTap: () async {
        final granted = await checkBluetoothPermissions();
        if(context.mounted) {
          if (!granted) {
            showAlert(
              context, 
              title: 'Perhatian', 
              content: 'Izin Bluetooth diperlukan'
            );
            return;
          }
          await handlePrintButton(context, appt, shop);
        }
      },
    );
  }
}