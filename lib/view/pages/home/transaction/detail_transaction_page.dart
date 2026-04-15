import 'package:adminrocket/core/custom/custom_svg.dart';
import 'package:adminrocket/core/util.dart';
import 'package:adminrocket/model/appt/appt.dart';
import 'package:adminrocket/model/shop/shop.dart';
import 'package:adminrocket/view/widgets/buttons/btn_order_finished.dart';
import 'package:adminrocket/view/widgets/buttons/btn_payment_done.dart';
import 'package:adminrocket/view/widgets/buttons/btn_print.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:intl/intl.dart';
import 'package:adminrocket/core/custom/custom_colors.dart';
import 'package:adminrocket/core/ext.dart';
import 'package:adminrocket/view/widgets/content/content_row.dart';
import 'package:adminrocket/view/widgets/addition/dotted_line.dart';

@RoutePage()
class DetailTransactionPage extends StatelessWidget {
  final Appt appt;
  final Shop shop;

  const DetailTransactionPage({
    super.key,
    required this.appt,
    required this.shop
  });

  @override
  Widget build(BuildContext context) {
    // final ValueNotifier<bool> isClick = ValueNotifier(false);

    return SafeArea(  
      child: Column(
        children: [
          Container(  
            height: 56,
            width: MediaQuery.of(context).size.width,
            color: Colors.white,
            margin: const EdgeInsets.symmetric(horizontal: 4),
            child: Row(  
              children: [
                IconButton(  
                  splashColor: Colors.transparent,
                  highlightColor: Colors.transparent,
                  onPressed: () {
                    context.router.maybePop();
                  },
                  icon: const Icon(
                    Icons.arrow_back_ios_rounded,
                    size: 18,
                  )
                ),
                const Spacer(flex: 1),
                const Center(
                  child: Text(  
                    'Detail Transaksi',
                    style: TextStyle(  
                      fontWeight: FontWeight.bold,
                      fontSize: 20
                    )
                  ),
                ),
                const Spacer(flex: 1),
                IconButton(  
                  splashColor: Colors.transparent,
                  highlightColor: Colors.transparent,
                  icon: const Icon(Icons.share),
                  onPressed: () {
                    captureAndShare(appt);
                  },
                )
              ]
            )
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: ScrollConfiguration(
                behavior: const ScrollBehavior().copyWith(overscroll: false),
                child: ListView(  
                  children: [
                    Material(
                      color: CustomColors.semiWhite,
                      borderRadius: BorderRadius.circular(16),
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
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 12),
                            child: Column(  
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const DottedLine(),
                                0.height24,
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
                                  contentColor: appt.statusPayment == 'settlement' 
                                  ? CustomColors.green : CustomColors.primaryColor
                                ),
                                0.height12,
                                ContentRow(  
                                  title: 'Metode Pembayaran',
                                  content: appt.paymentMethod != null && appt.paymentName != null
                                  ? '${appt.paymentMethod} (${appt.paymentName})'
                                  : appt.paymentName == null 
                                  ? appt.paymentMethod ?? '' : '',
                                  fwContent: FontWeight.w500,
                                  contentColor: const Color.fromRGBO(155, 81, 224, 1)
                                ),
                                0.height12,
                                ContentRow(  
                                  title: 'Waktu Pembayaran',
                                  content: appt.datePayment == null 
                                    ? '' : DateFormat('HH:mm').format(appt.datePayment!),
                                  fwContent: FontWeight.w300,
                                  contentColor: CustomColors.darkGrey
                                ),
                                0.height12,
                                ContentRow(  
                                  title: 'Tanggal Pembayaran',
                                  content: appt.datePayment == null
                                    ? '' : DateFormat('d MMMM yyyy', 'id_ID').format(appt.datePayment!),
                                  fwContent: FontWeight.w300,
                                  contentColor: CustomColors.darkGrey
                                ),
                                0.height12,
                                ContentRow(  
                                  title: 'Kendaraan',
                                  content: "${appt.car?.brand ?? ''} | ${appt.car?.plate ?? ''}",
                                  fwContent: FontWeight.w300,
                                  contentColor: CustomColors.darkGrey
                                ),
                                0.height12,
                                ContentRow(  
                                  title: 'Ukuran Kendaraan',
                                  content: appt.car?.size ?? '',
                                  fwContent: FontWeight.w300,
                                  contentColor: CustomColors.darkGrey
                                ),
                                0.height12,
                                ContentRow(  
                                  title: 'Jenis Layanan',
                                  content: appt.services!
                                    .map((service) => service.name ?? '')
                                    .join(', '),
                                  fwContent: FontWeight.w600,
                                  contentColor: CustomColors.darkGrey
                                ),
                                0.height12,
                                ContentRow(  
                                  title: 'Tanggal Booking',
                                  content: DateFormat('d MMMM yyyy', 'id_ID').format(parseSlotKeyDate(appt.slotKeys![0])!),
                                  fwContent: FontWeight.w600,
                                  contentColor: CustomColors.darkGrey
                                ),
                                0.height12,
                                ContentRow(  
                                  title: 'Jam Booking',
                                  content: buildTimeRange(appt.slotKeys!),
                                  fwContent: FontWeight.w600,
                                  contentColor: CustomColors.darkGrey
                                ),
                                0.height12,
                                ContentRow(  
                                  title: 'ID Transaksi',
                                  content: appt.id ?? '',
                                  fwContent: FontWeight.w300,
                                  contentColor: CustomColors.darkGrey
                                ),
                                0.height12,
                                const DottedLine(),
                                0.height12,
                                ContentRow(  
                                  title: 'Poin yang diperoleh',
                                  content: appt.getPoint?.toString() ?? '0',
                                  fwContent: FontWeight.w600,
                                  contentColor: CustomColors.darkGrey
                                ),
                                0.height12,
                                ContentRow(  
                                  title: 'Poin yang digunakan',
                                  content: appt.usedPoint?.toString() ?? '0',
                                  fwContent: FontWeight.w600,
                                  contentColor: CustomColors.darkGrey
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
                                        contentColor: CustomColors.darkGrey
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
                                  contentColor: CustomColors.darkGrey
                                ),
                                0.height12,
                                const ContentRow(  
                                  title: 'Biaya Admin',
                                  content: 'Gratis',
                                  fwContent: FontWeight.w300,
                                  contentColor: CustomColors.darkGrey
                                ),
                                0.height12,
                                const DottedLine(),
                                0.height12,
                                ContentRow(  
                                  title: 'Total',
                                  content: "Rp. ${NumberFormat.decimalPattern('id').format(appt.totalPrice)}",
                                  fwContent: FontWeight.bold,
                                  contentColor: Colors.black
                                ),
                                0.height12,
                              ]
                            ),
                          ),
                        ],
                      ),
                    ),
                    0.height20,
                    appt.statusAppt == 'Dalam Process' ? Column(
                      children: [
                        Row(  
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            BtnPrint(  
                              width: (MediaQuery.of(context).size.width - 24 - 8) / 2,
                              height: 40,
                              appt: appt,
                              shop: shop
                            ),
                            BtnOrderFinished(
                              width: (MediaQuery.of(context).size.width - 24 - 8) / 2,
                              height: 40,
                              appt: appt
                            )
                          ]
                        ),
                        0.height12
                      ],
                    ) : appt.statusPayment == 'settlement' ? Column(
                      children: [
                        BtnPrint(  
                          width: (MediaQuery.of(context).size.width - 24 - 8) / 2,
                          height: 40,
                          appt: appt,
                          shop: shop
                        ),
                        0.height12
                      ],
                    ) : appt.statusAppt == 'Berhasil' ? Row(  
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        BtnPrint(  
                          width: (MediaQuery.of(context).size.width - 24 - 8) / 2,
                          height: 40,
                          appt: appt,
                          shop: shop
                        ),
                        BtnPaymentDone(
                          width: (MediaQuery.of(context).size.width - 24 - 8) / 2,
                          height: 40,
                          apptId: appt.id ?? ''
                        )
                      ],
                    ) : const SizedBox.shrink()
                  ]
                ),
              ),
            ),
          ),
        ],
      )
    );
  }
}