import 'package:adminrocket/core/app_route/app_route.gr.dart';
import 'package:adminrocket/core/custom/custom_colors.dart';
import 'package:adminrocket/core/ext.dart';
import 'package:adminrocket/core/role_manager.dart';
import 'package:adminrocket/core/util.dart';
import 'package:adminrocket/model/category_service/category_service.dart';
import 'package:adminrocket/model/service/service.dart';
import 'package:adminrocket/view/blocs/filter/filter_bloc.dart';
import 'package:adminrocket/view/blocs/service/service_bloc.dart';
import 'package:adminrocket/view/widgets/buttons/btn2_footer.dart';
import 'package:adminrocket/view/widgets/containers/container_area.dart';
import 'package:adminrocket/view/widgets/containers/container_menu.dart';
import 'package:adminrocket/view/widgets/content/content_category.dart';
import 'package:adminrocket/view/widgets/overlays/show_alert.dart';
import 'package:adminrocket/view/widgets/overlays/show_cu_category.dart';
import 'package:adminrocket/view/widgets/overlays/show_confirmation.dart';
import 'package:adminrocket/view/widgets/overlays/show_success.dart';
import 'package:adminrocket/view/widgets/section/service_section.dart';
import 'package:auto_route/auto_route.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

@RoutePage()
class ServicePage extends StatelessWidget {
  const ServicePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<ServiceBloc, ServiceState>(
      listener: (_, state) {
        switch (state.status) {
          case StatusNow.successDelete:
          case StatusNow.successCreate:
            showSuccess(context, content: state.message);
            context.read<ServiceBloc>().add(const ServiceEvent.onResetStatus());
            context.read<ServiceBloc>().add(const ServiceEvent.onResetIds());
            break;

          case StatusNow.failure:
            showAlert(
              context, 
              title: 'Error', 
              content: state.message
            );
            context.read<ServiceBloc>().add(const ServiceEvent.onResetStatus());
          default:
            break;
        }
      },
      child: SafeArea(  
        child: Stack(
          children: [
            ScrollConfiguration(
              behavior: const ScrollBehavior().copyWith(overscroll: false),
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  child: Column( 
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start, 
                    children: [
                      0.height16,
                      const Text(  
                        'Area Layanan',
                        style: TextStyle( 
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: Colors.black
                        )
                      ),
                      0.height12, 
                      BlocBuilder<ServiceBloc, ServiceState>(
                        builder: (_, state) {
                          final isSelectionMode = state.areaIds.isNotEmpty;
              
                          return Column(  
                            children: [
                              0.height16,
                              Column(  
                                children: state.areas.map((area) {
                                final id = area.id!;
                                  
                                return ContainerArea(  
                                  id: id,
                                  readOnly: RoleManager().isAdmin(),
                                  title: area.name!,
                                  desc: area.desc!,
                                  areaIds: state.areaIds,
                                  areaActiveIds: state.areaActiveIds,
                                  isSelectionMode: isSelectionMode,
                                  onLongPress: () {
                                    context.read<ServiceBloc>().add(ServiceEvent.onAreaIdsChange(id: id));
                                  },
                                  onTap: () {
                                    if (isSelectionMode) {
                                      context.read<ServiceBloc>().add(ServiceEvent.onAreaIdsChange(id: id));
                                    } else {
                                      context.read<ServiceBloc>().add(ServiceEvent.onAreaActiveIdsChange(
                                        id: id
                                      ));
                                    }
                                  },
                                  onTapEdit: () {
                                    context.pushRoute(MgtAreaRoute(
                                      area: area,
                                      categories: state.categories,
                                      allServices: state.services,
                                      allowedCategories: area.allowedCategories
                                    )).whenComplete(() {
                                      if(context.mounted) {
                                        context.read<ServiceBloc>().add(const ServiceEvent.onResetIds());
                                      }
                                    });
                                  },
                                );
                              }).toList(),
                              ),
                              if(RoleManager().isOwner())GestureDetector(
                                onTap: () {
                                  context.pushRoute(MgtAreaRoute(
                                    isAdd: true,
                                    categories: state.categories,
                                    allServices: state.services,
                                  )).whenComplete(() {
                                    if(context.mounted) {
                                      context.read<ServiceBloc>().add(const ServiceEvent.onResetIds());
                                    }
                                  });
                                },
                                child: DottedBorder(
                                  options: const RoundedRectDottedBorderOptions(
                                    strokeWidth: 2,
                                    dashPattern: [3, 6],
                                    color: CustomColors.primaryColor,
                                    radius: Radius.circular(8),
                                  ),
                                  child: Container(  
                                    height: 80,
                                    width: MediaQuery.of(context).size.width - 12,
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(8)
                                    ),
                                    child: Row(  
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      crossAxisAlignment: CrossAxisAlignment.center,
                                      children: [
                                        const Icon(  
                                          Icons.add_circle_outline_rounded,
                                          color: CustomColors.primaryColor,
                                        ),
                                        0.width8,
                                        const Text(
                                          'Tambah Area',
                                          style: TextStyle(  
                                            color: CustomColors.primaryColor,
                                            fontWeight: FontWeight.bold,
                                  
                                          )
                                        )
                                      ],
                                    )
                                  ),
                                ),
                              ),
                            ],
                          );
                        }
                      ),
                      0.height16,
                      SizedBox(  
                        height: 40,
                        width: MediaQuery.of(context).size.width,
                        child: BlocSelector<FilterBloc, FilterState, String>(
                          selector: (state) => state.selectedSize!,
                          builder: (_, size) => Row(  
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              ContainerMenu(
                                width: MediaQuery.of(context).size.width / 9 - 12 - 8,
                                menu: 'Small',
                                type: size,
                                onSelected: (_) {
                                  context.read<FilterBloc>().add(const FilterEvent.onSizeChange(
                                    size: 'Small'
                                  ));
                                },
                              ),
                              0.width8,
                              ContainerMenu(
                                width: MediaQuery.of(context).size.width / 9 - 12 - 8,
                                menu: 'Medium',
                                type: size,
                                onSelected: (_) {
                                  context.read<FilterBloc>().add(const FilterEvent.onSizeChange(
                                    size: 'Medium'
                                  ));
                                },
                              ),
                              0.width8,
                              ContainerMenu(
                                width: MediaQuery.of(context).size.width / 9 - 12 - 8,
                                menu: 'Large',
                                type: size,
                                onSelected: (_) {
                                  context.read<FilterBloc>().add(const FilterEvent.onSizeChange(
                                    size: 'Large'
                                  ));
                                },
                              ),
                            ],
                          ),
                        )
                      ),
                      0.height20,
                      Flexible(
                        fit: FlexFit.loose,
                        child: BlocSelector<ServiceBloc, ServiceState, List<CategoryService>>(
                          selector: (state) => state.categories,
                          builder: (_, categories) {
                            return BlocSelector<ServiceBloc, ServiceState, List<Service>>(
                              selector: (state) => state.services,
                              builder: (_, allServices) => Column(
                                children: categories.map((category) {
                                  final List<Service> services = allServices
                                    .where((s) => s.categoryId == category.id)
                                    .toList();
              
                                  return Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      BlocSelector<FilterBloc, FilterState, String>(
                                        selector: (state) => state.selectedSize!,
                                        builder: (_, size) => ContentCategory(
                                          category: category,
                                          size: size.toLowerCase()
                                        ),
                                      ),
                                      0.height8,
                                      ServiceSection(
                                        data: services, 
                                        categoryId: category.id!
                                      ),
                                      0.height20
                                    ],
                                  );
                                }).toList(),
                              ),
                            );
                          },
                        ),
                      ),
                      if(RoleManager().isOwner()) 0.height20,
                      if(RoleManager().isOwner()) GestureDetector(
                        onTap: () {
                          showCuCategory(
                            context, 
                            isAdd: true
                          );
                        },
                        child: DottedBorder(
                          options: const RoundedRectDottedBorderOptions(
                            strokeWidth: 2,
                            dashPattern: [3, 6],
                            color: CustomColors.primaryColor,
                            radius: Radius.circular(8),
                          ),
                          child: Container(  
                            height: 50,
                            width: MediaQuery.of(context).size.width - 12,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(8)
                            ),
                            child: Row(  
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                const Icon(  
                                  Icons.add_circle_outline_rounded,
                                  color: CustomColors.primaryColor,
                                ),
                                0.width8,
                                const Text(
                                  'Tambah Kategori',
                                  style: TextStyle(  
                                    color: CustomColors.primaryColor,
                                    fontWeight: FontWeight.bold,
                          
                                  )
                                )
                              ],
                            )
                          ),
                        ),
                      ),
                      0.height12,
                      if(RoleManager().isOwner()) BlocSelector<ServiceBloc, ServiceState, Set<String>>(
                        selector: (state) => state.areaIds,
                        builder: (_, areaIds) => areaIds.isNotEmpty ? const SizedBox(height: 157) : const SizedBox.shrink(),
                      ),
                      if(RoleManager().isOwner())BlocSelector<ServiceBloc, ServiceState, Set<String>>(
                        selector: (state) => state.serviceIds,
                        builder: (_, serviceIds) => serviceIds.isNotEmpty ? const SizedBox(height: 157) : const SizedBox.shrink(),
                      ),
                      if(RoleManager().isOwner()) BlocSelector<ServiceBloc, ServiceState, Set<String>>(
                        selector: (state) => state.categoryIds,
                        builder: (_, categoryIds) => categoryIds.isNotEmpty ? const SizedBox(height: 157) : const SizedBox.shrink(),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            if(RoleManager().isOwner()) BlocSelector<ServiceBloc, ServiceState, StatusNow>(
              selector: (state) => state.status,
              builder: (_, status) => BlocSelector<ServiceBloc, ServiceState, Set<String>>(
                selector: (state) => state.areaIds,
                builder: (_, areaIds) => Btn2Footer(  
                  selectedIds: areaIds,
                  text1: 'Hapus',
                  text2: 'Kembali',
                  backgroundColor1: areaIds.isEmpty 
                  ? const Color.fromRGBO(240, 240, 240, 1)
                  : CustomColors.primaryColor,
                  backgroundColor2: Colors.white,
                  borderColor2: CustomColors.primaryColor,
                  textColor1: areaIds.isEmpty 
                  ? const Color.fromRGBO(157, 157, 157, 1)
                  : Colors.white,
                  textColor2: CustomColors.primaryColor,
                  onTap1: areaIds.isEmpty ? 
                  () {} : () {
                    showConfirmation(
                      context, 
                      title: 'Apakah yakin ingin menghapus area?', 
                      content: 'area akan dihapus secara permanen dan tidak dapat kembali', 
                      onYes: () {
                        context.read<ServiceBloc>().add(const ServiceEvent.onDeleteArea());
                      }
                    ); 
                  },
                  onTap2: () {
                    context.read<ServiceBloc>().add(const ServiceEvent.onResetIds());
                  },
                  child: status == StatusNow.loading ? const SizedBox(
                    height: 20,
                    width: 20,
                    child: CircularProgressIndicator(
                      color: Colors.white
                    ),
                  ) : null
                ),
              ),
            ),
            if(RoleManager().isOwner()) BlocSelector<ServiceBloc, ServiceState, StatusNow>(
              selector: (state) => state.status,
              builder: (_, status) => BlocSelector<ServiceBloc, ServiceState, Set<String>>(
                selector: (state) => state.serviceIds,
                builder: (_, serviceIds) => Btn2Footer(  
                  selectedIds: serviceIds,
                  text1: 'Hapus',
                  text2: 'Kembali',
                  backgroundColor1: serviceIds.isEmpty 
                  ? const Color.fromRGBO(240, 240, 240, 1)
                  : CustomColors.primaryColor,
                  backgroundColor2: Colors.white,
                  borderColor2: CustomColors.primaryColor,
                  textColor1: serviceIds.isEmpty 
                  ? const Color.fromRGBO(157, 157, 157, 1)
                  : Colors.white,
                  textColor2: CustomColors.primaryColor,
                  onTap1: serviceIds.isEmpty ? 
                  () {} : () {
                    showConfirmation(
                      context, 
                      title: 'Apakah yakin ingin menghapus service?', 
                      content: 'service akan dihapus secara permanen dan tidak dapat kembali', 
                      onYes: () {
                        context.read<ServiceBloc>().add(const ServiceEvent.onDeleteService());
                      }
                    ); 
                  },
                  onTap2: () {
                    context.read<ServiceBloc>().add(const ServiceEvent.onResetIds());
                  },
                  child: status == StatusNow.loading ? const SizedBox(
                    height: 20,
                    width: 20,
                    child: CircularProgressIndicator(
                      color: Colors.white
                    ),
                  ) : null
                )
              ),
            ),
            if(RoleManager().isOwner()) BlocSelector<ServiceBloc, ServiceState, StatusNow>(
              selector: (state) => state.status,
              builder: (_, status) => BlocSelector<ServiceBloc, ServiceState, Set<String>>(
                selector: (state) => state.categoryIds,
                builder: (_, categoryIds) => Btn2Footer(  
                  selectedIds: categoryIds,
                  text1: 'Hapus',
                  text2: 'Kembali',
                  backgroundColor1: categoryIds.isEmpty 
                  ? const Color.fromRGBO(240, 240, 240, 1)
                  : CustomColors.primaryColor,
                  backgroundColor2: Colors.white,
                  borderColor2: CustomColors.primaryColor,
                  textColor1: categoryIds.isEmpty 
                  ? const Color.fromRGBO(157, 157, 157, 1)
                  : Colors.white,
                  textColor2: CustomColors.primaryColor,
                  onTap1: categoryIds.isEmpty ? 
                  () {} : () {
                    showConfirmation(
                      context, 
                      title: 'Apakah yakin ingin menghapus category?', 
                      content: 'category akan dihapus secara permanen dan tidak dapat kembali', 
                      onYes: () {
                        context.read<ServiceBloc>().add(const ServiceEvent.onDeleteCategory());
                      }
                    ); 
                  },
                  onTap2: () {
                    context.read<ServiceBloc>().add(const ServiceEvent.onResetIds());
                  },
                  child: status == StatusNow.loading ? const SizedBox(
                    height: 20,
                    width: 20,
                    child: CircularProgressIndicator(
                      color: Colors.white
                    ),
                  ) : null
                )
              ),
            )
          ],
        )
      ),
    );
  }
}