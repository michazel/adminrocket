import 'package:adminrocket/core/custom/custom_svg.dart';
import 'package:adminrocket/core/util.dart';
import 'package:adminrocket/view/blocs/appointment/appointment_bloc.dart';
import 'package:adminrocket/view/widgets/choose_custom/custom_dropdown.dart';
import 'package:adminrocket/view/widgets/overlays/show_alert.dart';
import 'package:adminrocket/view/widgets/overlays/show_calendar.dart';
import 'package:adminrocket/view/widgets/overlays/show_time.dart';
import 'package:flutter/material.dart';
import 'package:adminrocket/core/custom/custom_colors.dart';
import 'package:adminrocket/core/ext.dart';
import 'package:adminrocket/view/widgets/buttons/btn.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:intl/intl.dart';

void showPaymentDone(BuildContext context, String apptId) async {
  final apptBloc = context.read<AppointmentBloc>();

  await showGeneralDialog(
    context: context,
    barrierDismissible: true,
    barrierLabel: 'Dismiss',
    barrierColor: Colors.black.withValues(alpha: 0.15), 
    transitionDuration: const Duration(milliseconds: 200),
    pageBuilder: (_, __, ___) => BlocProvider.value(
      value: apptBloc,
      child: Center(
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
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(  
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(  
                      'pembayaran selesai',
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
                Container(  
                  width: MediaQuery.of(context).size.width - 48 - 48,
                  height: 1,
                  color: CustomColors.grey,
                ),
                0.height24,
                Row(  
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    SizedBox(
                      width: (MediaQuery.of(context).size.width - 48 - 48 - 8) / 2,
                      child: const Text(  
                        'Tanggal',
                        style: TextStyle(  
                          fontSize: 12,
                          color: Colors.black,
                          fontWeight: FontWeight.normal,
                          decoration: TextDecoration.none,
                          fontFamily: 'Inter'
                        )
                      ),
                    ),
                    SizedBox(
                      width: (MediaQuery.of(context).size.width - 48 - 48 - 8) / 2,
                      child: const Text(  
                        'Waktu',
                        style: TextStyle(  
                          fontSize: 12,
                          color: Colors.black,
                          fontWeight: FontWeight.normal,
                          decoration: TextDecoration.none,
                          fontFamily: 'Inter'
                        )
                      ),
                    ),
                  ]
                ),
                0.height8,
                Row(  
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    BlocSelector<AppointmentBloc, AppointmentState, DateTime?>(
                      selector: (state) => state.date,
                      builder: (_, date) => GestureDetector(
                        onTap: () {
                          showCalendar(
                            context,
                            onTap: (date) {
                              context.read<AppointmentBloc>().add(AppointmentEvent.onDateChange(
                                date: date
                              ));
                            },
                          );
                        },
                        child: Container(  
                          width: (MediaQuery.of(context).size.width - 48 - 48 - 8) / 2,
                          height: 34,
                          decoration: BoxDecoration(  
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(
                              color: CustomColors.darkGrey,
                              width: 0.5
                            )
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              0.width12,
                              Icon(
                                Icons.calendar_today_rounded,
                                color: date != null 
                                ? CustomColors.primaryColor : CustomColors.darkGrey,
                                size: 18,
                              ),
                              0.width12,
                              Text(  
                                date != null ? DateFormat('dd/MM/yyyy').format(date) : 'DD / MM / YY',
                                style: const TextStyle(  
                                  fontSize: 12,
                                  color: Colors.black,
                                  fontWeight: FontWeight.normal,
                                  decoration: TextDecoration.none,
                                  fontFamily: 'Inter'
                                )
                              ),
                            ],
                          )
                        ),
                      ),
                    ),
                    BlocSelector<AppointmentBloc, AppointmentState, DateTime?>(
                      selector: (state) => state.time,
                      builder: (_, time) {
                        return GestureDetector(
                          onTap: () {
                            showTime(
                              context,
                              interval: 1,
                              onTap: (time) {
                                context.read<AppointmentBloc>().add(
                                  AppointmentEvent.onTimeChange(time: time),
                                );
                              },
                            );
                          },
                          child: Container(  
                            width: (MediaQuery.of(context).size.width - 48 - 48 - 8) / 2,
                            height: 34,
                            decoration: BoxDecoration(  
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(
                                color: CustomColors.darkGrey,
                                width: 0.5
                              )
                            ),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                0.width12,
                                Icon(
                                  Icons.query_builder_rounded,
                                  color: time != null 
                                  ? CustomColors.primaryColor : CustomColors.darkGrey,
                                  size: 18,
                                ),
                                0.width12,
                                Text(  
                                  time != null ? DateFormat('HH:mm').format(time) : '-',
                                  style: const TextStyle(  
                                    fontSize: 12,
                                    color: Colors.black,
                                    fontWeight: FontWeight.normal,
                                    decoration: TextDecoration.none,
                                    fontFamily: 'Inter'
                                  )
                                ),
                              ],
                            )
                          ),
                        );
                      }
                    )
                  ],
                ),
                0.height12,
                const Text(  
                  'Metode pembayaran',
                  style: TextStyle(  
                    fontSize: 12,
                    color: Colors.black,
                    fontWeight: FontWeight.normal,
                    decoration: TextDecoration.none,
                    fontFamily: 'Inter'
                  )
                ),
                0.height8,
                BlocSelector<AppointmentBloc, AppointmentState, String?>(
                  selector: (state) => state.selectedPayment,
                  builder: (_, selectedPayment) => Material(
                    color: Colors.transparent,
                    child: CustomDropdown<String>(
                      selectedItem: selectedPayment,
                      onChanged: (payment) {
                        context.read<AppointmentBloc>().add(AppointmentEvent.onSelectedPaymentChange(
                          selectedPayment: payment
                        ));
                      },
                      hint: 'Pilih Metode Pembayaran',
                      items: const [
                        'Cash', 
                        'M-Banking', 
                        'QRIS',
                      ],
                      itemLabel: (val) => val,
                    ),
                  ),
                ),
                0.height20,
                Row(  
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Btn(  
                      width: (MediaQuery.of(context).size.width - 48 - 48 - 8) / 2,
                      colorBtn: CustomColors.primaryColor,
                      text: 'Batal',
                      textColor: Colors.white,
                      fontSize: 12,
                      borderRadius: BorderRadius.circular(12),
                      onTap: () => Navigator.of(context, rootNavigator: true).pop()
                    ),
                    BlocBuilder<AppointmentBloc, AppointmentState>(
                      builder: (_, state) => Btn(  
                        width: (MediaQuery.of(context).size.width - 48 - 48 - 8) / 2,
                        colorBtn: Colors.white,
                        text: 'Simpan',
                        textColor: CustomColors.primaryColor,
                        fontSize: 12,
                        borderRadius: BorderRadius.circular(12),
                        borderBtn: Border.all(
                          color: CustomColors.primaryColor,
                          width: 1
                        ),
                        onTap: state.status != StatusNow.loading && state.selectedPayment != null 
                        && state.date != null && state.time != null ? () {
                          context.read<AppointmentBloc>().add(AppointmentEvent.onPaymentDone(  
                            apptId: apptId,
                          ));

                          Navigator.of(context, rootNavigator: true).pop();
                        } : () {
                          showAlert(
                            context, 
                            title: 'Perhatian', 
                            content: 'Mohon untuk bisa mengisi form yang telah disediakan'
                          );
                        },
                        child: state.status == StatusNow.loading ? const SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(
                            color: CustomColors.primaryColor
                          ),
                        ) : null
                      ),
                    )
                  ]
                )
              ],
            )
          )
        ),
      ),
    ),
  ).then((_) {
    if(context.mounted) {
      context.read<AppointmentBloc>().add(const AppointmentEvent.onResetForm());
    }
  });
}