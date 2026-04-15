import 'package:adminrocket/model/service/service.dart';
import 'package:adminrocket/view/blocs/filter/filter_bloc.dart';
import 'package:adminrocket/view/widgets/content/content_mgt_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ServiceSection extends StatelessWidget {
  final List<Service> data;
  final String categoryId;

  const ServiceSection({
    super.key,
    required this.data,
    required this.categoryId
  });

  @override
  Widget build(BuildContext context) {
    return BlocSelector<FilterBloc, FilterState, String>(
      selector: (state) => state.selectedSize!,
      builder: (_, size) => size == 'Small' ? ContentMgtService(  
        data: data,
        size: 'small',
        categoryId: categoryId
      ) : size == 'Medium' ? ContentMgtService(  
        data: data,
        size: 'medium',
        categoryId: categoryId
      ) : ContentMgtService(  
        data: data,
        size: 'large',
        categoryId: categoryId
      )
    );
  }
}