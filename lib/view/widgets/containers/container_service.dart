import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:adminrocket/core/ext.dart';
import 'package:adminrocket/model/category_service/category_service.dart';
import 'package:adminrocket/model/service/service.dart';
import 'package:adminrocket/view/widgets/choose_custom/custom_checklist.dart';
import 'package:adminrocket/view/widgets/choose_custom/custom_radio.dart';

class ContainerService extends StatelessWidget {
  final Service service;
  final String? size;
  final Set<Service>? selectedServices;
  final CategoryService? category;
  final void Function(Service) onChanged;

  const ContainerService({
    super.key,
    required this.service,
    required this.size,
    this.selectedServices = const {},
    required this.category,
    required this.onChanged
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: GestureDetector(
        onTap: () {
          onChanged(service);
        },
        child: Container(
          width: MediaQuery.of(context).size.width - 24,
          color: Colors.transparent,
          child: Row(  
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text.rich(  
                    TextSpan(  
                      children: [
                        TextSpan(  
                          text: service.name,
                          style: const TextStyle(  
                            fontWeight: FontWeight.normal,
                            fontSize: 14
                          ),
                        ),
                        TextSpan(  
                          text: " (+ Rp.${NumberFormat("#,###", "id_ID").format(service.price?[size])})",
                          style: const TextStyle(  
                            fontWeight: FontWeight.bold,
                            fontSize: 14
                          ),
                        ),
                      ]
                    )
                  ),
                  0.height8,
                  Text.rich(  
                    TextSpan(  
                      children: [
                        const TextSpan(  
                          text: 'Time Estimate',
                          style: TextStyle(  
                            fontWeight: FontWeight.w100,
                            fontSize: 14
                          ),
                        ),
                        TextSpan(  
                          text: ' + ${service.duration} Menit',
                          style: const TextStyle(  
                            fontWeight: FontWeight.normal,
                            fontSize: 14
                          ),
                        ),
                      ]
                    )
                  )
                ],
              ),
              const Spacer(flex: 1),
              category?.choose == 'Radio'
              ? CustomRadio<Service>(
                id: service,
                groupValue: selectedServices!
                    .where((s) => s.categoryId == category?.id)
                    .cast<Service?>()
                    .firstOrNull, 
                onChanged: (val) {

                  final updated = selectedServices!
                      .where((s) => s.categoryId != category?.id)
                      .toSet();

                  updated.add(val);

                  onChanged(val); 
                },
              )
              : CustomChecklist<Service>(
                id: service,
                selectedIds: selectedServices!,
                onChanged: (val) => onChanged(val),
              )
            ],
          ),
        ),
      ),
    );
  }
}