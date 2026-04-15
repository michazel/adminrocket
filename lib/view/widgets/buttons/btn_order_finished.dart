import 'package:adminrocket/controller/notifications/notify_user.dart';
import 'package:adminrocket/core/custom/custom_colors.dart';
import 'package:adminrocket/model/appt/appt.dart';
import 'package:adminrocket/view/blocs/appointment/appointment_bloc.dart';
import 'package:adminrocket/view/widgets/buttons/btn.dart';
import 'package:adminrocket/view/widgets/overlays/show_confirmation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class BtnOrderFinished extends StatelessWidget {
  final double? width;
  final double? height;
  final Appt appt;

  const BtnOrderFinished({
    super.key,
    this.width,
    this.height,
    required this.appt
  });

  @override
  Widget build(BuildContext context) {
    return Btn( 
      width: width,
      height: height,
      colorBtn: CustomColors.green,
      text: 'Pesanan Selesai',
      textColor: Colors.white,
      fontSize: 12,
      borderRadius: BorderRadius.circular(12),
      onTap: () {
        showConfirmation(
          context, 
          title: 'Selesaikan', 
          content: 'Pelanggan akan mendapat notifikasi setelah pesanan selesai', 
          onYes: () {
            context.read<AppointmentBloc>().add(AppointmentEvent.onFinished(  
              apptId: appt.id,
            ));
            
            notifyUser(  
              userId: appt.user?.id ?? '',
              title: 'Cucian Telah Selesai',
              body: 'Mobil anda bisa diambil ditempat sekarang'
            );
          }
        );
      },
    );
  }
}