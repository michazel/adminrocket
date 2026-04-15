import 'package:adminrocket/core/custom/custom_colors.dart';
import 'package:adminrocket/core/custom/custom_svg.dart';
import 'package:adminrocket/core/ext.dart';
import 'package:adminrocket/core/util.dart';
import 'package:adminrocket/model/appt/appt.dart';
import 'package:adminrocket/view/widgets/addition/dotted_line.dart';
import 'package:adminrocket/view/widgets/content/content_row.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:intl/intl.dart';

class TransactionShare extends StatelessWidget {
  final Appt appt;

  const TransactionShare({
    super.key,
    required this.appt,
  });

  @override
  Widget build(BuildContext context) {
    return RepaintBoundary(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12),
        child: Container(
          width: 384,
          color: Colors.white,
          child: Column(  
            children: [
              0.height16,
              Container(  
                height: 48,
                width: 48,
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
                      width: 28,
                      height: 28,
                    )
                  )
              ),
              0.height12,
              Text(  
                "Rp. ${NumberFormat("#,###", "id_ID").format(appt.totalPrice)}",
                style: const TextStyle(  
                  fontWeight: FontWeight.bold,
                  fontSize: 20
                )
              ),
              if(appt.statusPayment == 'settlement') 0.height4,
              if(appt.statusPayment == 'settlement') Text(  
                "Ditransfer dari ${appt.user?.name ?? ''}",
                style: const TextStyle(  
                  fontSize: 12,
                  fontWeight: FontWeight.w500
                )
              ),
              if(appt.statusPayment == 'settlement') 0.height4,
              if(appt.statusPayment == 'settlement') Text(  
                appt.paymentMethod != null && appt.paymentName != null
                  ? '${appt.paymentMethod} (${appt.paymentName})'
                  : appt.paymentName == null 
                  ? appt.paymentMethod ?? '' : '',
                style: const TextStyle(  
                  fontWeight: FontWeight.w500,
                  fontSize: 12
                )
              ),
              0.height16,
              Column(  
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const DottedLine(),
                  0.height16,
                  const Text(  
                    'Rincian Transaksi',
                    style: TextStyle(  
                      fontSize: 12,
                      fontWeight: FontWeight.bold
                    )
                  ),
                  0.height12,
                  ContentRow(  
                    title: 'Status Pembayaran',
                    content: appt.statusPayment == 'settlement' 
                      ? 'Selesai' : 'Menunggu',
                    fwContent: FontWeight.w500,
                    contentColor: Colors.black,
                    isPrint: true,
                  ),
                  0.height12,
                  ContentRow(  
                    title: 'Metode Pembayaran',
                    content: appt.paymentMethod != null && appt.paymentName != null
                      ? '${appt.paymentMethod} (${appt.paymentName})'
                      : appt.paymentName == null 
                      ? appt.paymentMethod ?? '' : '',
                    fwContent: FontWeight.w500,
                    contentColor: Colors.black,
                    isPrint: true,
                  ),
                  0.height12,
                  ContentRow(  
                    title: 'Waktu Pembayaran',
                    content: appt.datePayment == null 
                      ? '' : DateFormat('HH:mm').format(appt.datePayment!),
                    fwContent: FontWeight.w300,
                    contentColor: Colors.black,
                    isPrint: true,
                  ),
                  0.height12,
                  ContentRow(  
                    title: 'Tanggal Pembayaran',
                    content: appt.datePayment == null
                      ? '' : DateFormat('d MMMM yyyy', 'id_ID').format(appt.datePayment!),
                    fwContent: FontWeight.w300,
                    contentColor: Colors.black,
                    isPrint: true,
                  ),
                  0.height12,
                  ContentRow(  
                    title: 'Kendaraan',
                    content: "${appt.car?.brand ?? ''} | ${appt.car?.plate ?? ''}",
                    fwContent: FontWeight.w300,
                    contentColor: CustomColors.darkGrey,
                    isPrint: true,
                  ),
                  0.height12,
                  ContentRow(  
                    title: 'Ukuran Kendaraan',
                    content: appt.car?.size ?? '',
                    fwContent: FontWeight.w300,
                    contentColor: CustomColors.darkGrey,
                    isPrint: true,
                  ),
                  0.height12,
                  ContentRow(  
                    title: 'Tanggal Booking',
                    content: DateFormat('d MMMM yyyy', 'id_ID').format(parseSlotKeyDate(appt.slotKeys![0])!),
                    fwContent: FontWeight.w600,
                    contentColor: CustomColors.darkGrey,
                    isPrint: true,
                  ),
                  0.height12,
                  ContentRow(  
                    title: 'Jam Booking',
                    content: buildTimeRange(appt.slotKeys!),
                    fwContent: FontWeight.w600,
                    contentColor: CustomColors.darkGrey,
                    isPrint: true,
                  ),
                  0.height12,
                  ContentRow(  
                    title: 'ID Transaksi',
                    content: appt.id ?? '',
                    fwContent: FontWeight.w300,
                    contentColor: CustomColors.darkGrey,
                    isPrint: true,
                  ),
                  0.height12,
                  const DottedLine(),
                  0.height12,
                  ContentRow(  
                    title: 'Poin yang diperoleh',
                    content: appt.getPoint?.toString() ?? '0',
                    fwContent: FontWeight.w600,
                    contentColor: CustomColors.darkGrey,
                    isPrint: true,
                  ),
                  0.height12,
                  ContentRow(  
                    title: 'Poin yang digunakan',
                    content: appt.usedPoint?.toString() ?? '0',
                    fwContent: FontWeight.w600,
                    contentColor: CustomColors.darkGrey,
                    isPrint: true,
                  ),
                  0.height12,
                  const DottedLine(),
                  0.height12,
                  ...appt.services!.map((service) {
                    return Column(
                      children: [
                        ContentRow(
                          title: service.name ?? '', 
                          content: NumberFormat.decimalPattern('id').format(service.price?[appt.car?.size?.toLowerCase()] ?? 0),
                          fwContent: FontWeight.bold, 
                          contentColor: CustomColors.darkGrey,
                          isPrint: true,
                        ),
                        0.height12
                      ],
                    );
                  }),
                  0.height12,
                  ContentRow(  
                    title: 'Jumlah',
                    content: "Rp. ${NumberFormat.decimalPattern('id').format(appt.totalPrice)}",
                    fwContent: FontWeight.w600,
                    contentColor: CustomColors.darkGrey,
                    isPrint: true,
                  ),
                  0.height12,
                  const ContentRow(  
                    title: 'Biaya Admin',
                    content: 'Gratis',
                    fwContent: FontWeight.w300,
                    contentColor: CustomColors.darkGrey,
                    isPrint: true,
                  ),
                  0.height12,
                  const DottedLine(),
                  0.height12,
                  ContentRow(  
                    title: 'Total',
                    content: "Rp. ${NumberFormat.decimalPattern('id').format(appt.totalPrice)}",
                    fwContent: FontWeight.bold,
                    contentColor: Colors.black,
                    isPrint: true,
                  ),
                  0.height12,
                ]
              ),
            ],
          ),
        ),
      ),
    );
  }
}