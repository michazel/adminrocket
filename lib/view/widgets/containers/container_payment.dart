import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:adminrocket/core/ext.dart';
import 'package:adminrocket/view/blocs/appointment/appointment_bloc.dart';
import 'package:adminrocket/view/widgets/choose_custom/custom_radio.dart';

class ContainerPayment extends StatelessWidget {
  final String image;
  final String paymentMethod;
  final void Function(String) onChanged;

  const ContainerPayment({
    super.key,
    required this.image,
    required this.paymentMethod,
    required this.onChanged
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: GestureDetector(
        onTap: () => onChanged(paymentMethod),
        child: Container(  
          height: 50,
          width: MediaQuery.of(context).size.width - 24,
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
          margin: const EdgeInsets.symmetric(horizontal: 12),
          decoration: BoxDecoration(
            border: Border.all(
              color: const Color.fromRGBO(226, 224, 226, 1),
              width: 0.7
            ),
            borderRadius: BorderRadius.circular(8)
          ),
          child: Row(  
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Image.asset(
                'assets/images/bank/$image',
                width: 34,
                height: 13,
              ),
              4.width8,
              Text(  
                paymentMethod,
                style: const TextStyle(  
                  fontSize: 12,
                )
              ),
              const Spacer(flex: 1),
              BlocSelector<AppointmentBloc, AppointmentState, String?>(
                selector: (state) => state.selectedPayment,
                builder: (_, selectedPayment) => CustomRadio(  
                  id: paymentMethod,
                  groupValue: selectedPayment,
                  onChanged: (id) => onChanged(id),
                ),
              )
            ],
          )
        ),
      ),
    );
  }
}