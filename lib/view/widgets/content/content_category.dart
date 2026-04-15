import 'package:adminrocket/core/role_manager.dart';
import 'package:adminrocket/model/category_service/category_service.dart';
import 'package:adminrocket/view/blocs/service/service_bloc.dart';
import 'package:adminrocket/view/widgets/containers/container_mgt_category.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ContentCategory extends StatelessWidget {
  final CategoryService category;
  final String size;

  const ContentCategory({
    super.key,
    required this.category,
    required this.size
  });

  @override
  Widget build(BuildContext context) {
    return BlocSelector<ServiceBloc, ServiceState, Set<String>>(
      selector: (state) => state.categoryIds,
      builder: (_, categoryIds) {
        final isSelectionMode = categoryIds.isNotEmpty;

        return ContainerMgtCategory(
          readOnly: RoleManager().isAdmin(),  
          title: category.category!,
          category: category,
          size: size,
          categoryIds: categoryIds,
          isSelectionMode: isSelectionMode,
          onLongPress: () {
            context.read<ServiceBloc>().add(ServiceEvent.onCategoryIdsChange(
              id: category.id!
            ));
          },
          onTap: () {
            if(isSelectionMode) {
              context.read<ServiceBloc>().add(ServiceEvent.onCategoryIdsChange(
                id: category.id!
              ));
            }
          }
        );
      } 
    );
  }
}