import 'package:adminrocket/model/category_service/category_service.dart';
import 'package:adminrocket/model/service/service.dart';
import 'package:adminrocket/view/widgets/containers/container_service.dart';
import 'package:flutter/material.dart';

class ContentService extends StatelessWidget {
  final List<Service> data;
  final String? size;
  final CategoryService? category;
  final Set<Service>? selectedServices;
  final void Function(Service) onChanged;

  const ContentService({
    super.key,
    required this.data,
    required this.size,
    required this.category,
    this.selectedServices = const {},
    required this.onChanged
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        child: Column(  
          children: data.map((service) {
          return size == null ? const SizedBox.shrink() : ContainerService(  
            service: service,
            selectedServices: selectedServices,
            category: category,
            size: size,
            onChanged: (val) => onChanged(val),
          );
        }).toList(),
        ),
      ),
    );
  }
}