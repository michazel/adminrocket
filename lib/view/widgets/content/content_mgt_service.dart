import 'package:adminrocket/core/app_route/app_route.gr.dart';
import 'package:adminrocket/core/role_manager.dart';
import 'package:adminrocket/model/service/service.dart';
import 'package:adminrocket/view/blocs/service/service_bloc.dart';
import 'package:adminrocket/view/widgets/containers/container_mgt_service.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ContentMgtService extends StatelessWidget {
  final List<Service> data;
  final String size;
  final String categoryId;

  const ContentMgtService({
    super.key,
    required this.data,
    required this.size,
    required this.categoryId
  });

  @override
  Widget build(BuildContext context) {
    return BlocSelector<ServiceBloc, ServiceState, Set<String>>(
      selector: (state) => state.serviceIds,
      builder: (_, serviceIds) {
        final isSelectionMode = serviceIds.isNotEmpty;
        
        return SafeArea(
          child: SingleChildScrollView(
            child: Column(  
              children: data.map((service) {
              final id = service.id!;
                
              return service.price![size] != null ? ContainerMgtService(  
                id: id,
                readOnly: RoleManager().isAdmin(),
                service: service.name!,
                price: service.price![size]!,
                minute: service.duration!,
                serviceIds: serviceIds,
                isSelectionMode: isSelectionMode,
                onLongPress: () {
                  context.read<ServiceBloc>().add(ServiceEvent.onServiceIdsChange(id: id));
                },
                onTap: () {
                  if (isSelectionMode) {
                    context.read<ServiceBloc>().add(ServiceEvent.onServiceIdsChange(id: id));
                  }
                },
                onTapEdit: () {
                  context.pushRoute(MgtServiceRoute(
                    categoryId: categoryId,
                    service: service
                  ));
                },
              ) : const SizedBox.shrink();
            }).toList()),
          ),
        );
      }
    );
  }
}