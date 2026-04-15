import 'package:adminrocket/core/custom/custom_colors.dart';
import 'package:adminrocket/core/custom/custom_svg.dart';
import 'package:adminrocket/core/util.dart';
import 'package:adminrocket/model/appt/appt.dart';
import 'package:adminrocket/view/widgets/content/content_row.dart';
import 'package:adminrocket/view/widgets/addition/dotted_line.dart';
import 'package:flutter/material.dart';
import 'package:adminrocket/core/ext.dart';
import 'package:flutter_svg/svg.dart';
import 'package:intl/intl.dart';

void showDetailAppt(
  BuildContext context, 
  {
    required Appt appt
  }
  ) async {
  await showGeneralDialog(
    context: context,
    barrierDismissible: true,
    barrierLabel: 'Dismiss',
    barrierColor: Colors.black.withValues(alpha: 0.15), 
    transitionDuration: const Duration(milliseconds: 200),
    pageBuilder: (_, __, ___) => Center(
      child: Container(
        width: MediaQuery.of(context).size.width - 48,
        decoration: BoxDecoration(  
          color: Colors.white,
          borderRadius: BorderRadius.circular(12)
        ),
        child: Padding(  
          padding: const EdgeInsets.all(24),
          child: Column(  
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(  
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(  
                    'Detail Pesanan',
                    style: TextStyle(  
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                      color: Colors.black,
                      decoration: TextDecoration.none,
                      fontFamily: 'Inter'
                    )
                  ),
                  GestureDetector(
                    onTap: () {
                      Navigator.of(context, rootNavigator: true).pop();
                    },
                    child: SvgPicture.asset(
                      CustomSvg.cancel,
                      height: 22,
                      width: 22,
                    )
                  )
                ],
              ),
              0.height16,
              ContentRow(  
                title: 'Nama',
                content: appt.user?.name ?? '',
                fwContent: FontWeight.normal,
                contentColor: CustomColors.grey,
                isShow: true
              ),
              0.height12,
              ContentRow(  
                title: 'Kendaraan',
                content: "${appt.car?.brand ?? ''} | ${appt.car?.plate ?? ''}",
                fwContent: FontWeight.normal,
                contentColor: CustomColors.grey,
                isShow: true
              ),
              0.height12,
              ContentRow(  
                title: 'Ukuran Kendaraan',
                content: appt.car?.size ?? '',
                fwContent: FontWeight.normal,
                contentColor: CustomColors.grey,
                isShow: true
              ),
              0.height12,
              ContentRow(  
                title: 'Warna Kendaraan',
                content: appt.car?.color ?? '',
                fwContent: FontWeight.normal,
                contentColor: CustomColors.grey,
                isShow: true
              ),
              0.height12,
              ContentRow(  
                title: 'Tanggal Booking',
                content: DateFormat('d MMMM yyyy', 'id_ID').format(parseSlotKeyDate(appt.slotKeys![0])!),
                fwContent: FontWeight.bold,
                contentColor: CustomColors.grey,
                isShow: true
              ),
              0.height12,
              ContentRow(  
                title: 'Jam Booking',
                content: buildTimeRange(appt.slotKeys!),
                fwContent: FontWeight.bold,
                contentColor: CustomColors.grey,
                isShow: true
              ),
              0.height12,
              ContentRow(  
                title: 'Layanan',
                content: appt.services!
                  .map((service) => service.name ?? '')
                  .join(' | '),
                fwContent: FontWeight.bold,
                contentColor: CustomColors.grey,
                isShow: true
              ),
              0.height32,
              const DottedLine(),
              0.height20,
              ContentRow(  
                title: 'Notes',
                content: (appt.note!.isEmpty) ? '---' : appt.note!,
                fwContent: FontWeight.normal,
                contentColor: CustomColors.grey,
                isShow: true
              ),
            ],
          )
        )
      ),
    ),
  );
}