import 'package:adminrocket/core/custom/custom_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:adminrocket/core/ext.dart';
import 'package:adminrocket/model/car/car.dart';
import 'package:adminrocket/view/blocs/appointment/appointment_bloc.dart';
import 'package:adminrocket/view/widgets/choose_custom/custom_radio.dart';

class ContainerCar extends StatelessWidget {
  final Car car;
  final void Function(String) onChanged;

  const ContainerCar({
    super.key,
    required this.car,
    required this.onChanged
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: GestureDetector(
        onTap: () => onChanged(car.id!),
        child: Container(
          width: MediaQuery.of(context).size.width - 24,
          color: Colors.transparent,
          child: Row(  
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(  
                      '${car.brand} | ${car.plate}',
                      style: const TextStyle(  
                        fontWeight: FontWeight.bold,
                        fontSize: 14
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    0.height8,
                    Row( 
                      children: [
                        Text.rich(  
                          TextSpan(  
                            children: [
                              const TextSpan(  
                                text: 'Ukuran ',
                                style: TextStyle(  
                                  fontWeight: FontWeight.normal,
                                  fontSize: 14
                                ),
                              ),
                              TextSpan(  
                                text: car.size,
                                style: const TextStyle(  
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14
                                ),
                              ),
                            ]
                          )
                        ),
                        const Text(  
                          ' | ',
                          style: TextStyle(  
                            fontWeight: FontWeight.normal,
                            fontSize: 14,
                            color: CustomColors.darkGrey
                          ),
                        ),
                        Text.rich(  
                          TextSpan(  
                            children: [
                              const TextSpan(  
                                text: 'Warna ',
                                style: TextStyle(  
                                  fontWeight: FontWeight.normal,
                                  fontSize: 14
                                ),
                              ),
                              TextSpan(  
                                text: car.color,
                                style: const TextStyle(  
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14
                                ),
                              ),
                            ]
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    )
                  ],
                ),
              ),
              0.width16,
              BlocSelector<AppointmentBloc, AppointmentState, Car?>(
                selector: (state) => state.selectedCar,
                builder: (_, selectedCar) => CustomRadio(  
                  id: car.id!,
                  groupValue: selectedCar?.id ?? '',
                  onChanged: (id) => onChanged(id),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}