import 'package:adminrocket/core/custom/custom_colors.dart';
import 'package:adminrocket/core/ext.dart';
import 'package:adminrocket/core/util.dart';
import 'package:adminrocket/model/area/area.dart';
import 'package:adminrocket/model/category_service/category_service.dart';
import 'package:adminrocket/model/service/service.dart';
import 'package:adminrocket/view/blocs/service/service_bloc.dart';
import 'package:adminrocket/view/widgets/buttons/btn_footer_fixed.dart';
import 'package:adminrocket/view/widgets/choose_custom/custom_dropdown_checklist.dart';
import 'package:adminrocket/view/widgets/overlays/show_success.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

@RoutePage()
class MgtAreaPage extends StatefulWidget {
  final Area? area;
  final List<CategoryService> categories;
  final List<Service> allServices;
  final List<String>? allowedCategories;
  final bool isAdd;

  const MgtAreaPage({
    super.key,
    this.area,
    required this.categories,
    required this.allServices,
    this.allowedCategories = const [],
    this.isAdd = false
  });

  @override
  State<MgtAreaPage> createState() => _MgtAreaPageState();
}

class _MgtAreaPageState extends State<MgtAreaPage> {
  TextEditingController nameController = TextEditingController();
  TextEditingController descController = TextEditingController();

  final ValueNotifier<Map<String, dynamic>> formData = ValueNotifier({
    'name': '',
    'desc': '',
  });

  @override
  void initState() {
    nameController = TextEditingController(text: widget.area?.name);
    descController = TextEditingController(text: widget.area?.desc);

    formData.value = {
      'name': widget.area?.name ?? '',
      'desc': widget.area?.desc ?? '',
    };

    final allowed = widget.area?.allowedCategories ?? [];
    for (final id in allowed) {
      context.read<ServiceBloc>().add(
        ServiceEvent.onCategoryIdsChange(id: id),
      );
    }

    super.initState();
  }

  @override
  void dispose() {
    nameController.dispose();
    descController.dispose();
    formData.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<ServiceBloc, ServiceState>(
      listener: (_, state) {
        switch (state.status) {
          case StatusNow.successCreate:
          case StatusNow.successEdit:
            showSuccess(context, content: state.message);
            context.maybePop();
            context.read<ServiceBloc>().add(const ServiceEvent.onResetStatus());
            break;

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
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      0.height16,
                      const Text(  
                        'Nama',
                        style: TextStyle(  
                          color: Colors.black,
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                        )
                      ),
                      0.height8,
                      SizedBox(
                        width: MediaQuery.of(context).size.width - 24,
                        height: 50,
                        child: ValueListenableBuilder(
                          valueListenable: formData,
                          builder: (_, val, child) => TextField(
                            controller: nameController,
                            onChanged: (val) {
                              formData.value = {
                                ...formData.value,
                                'name': val.trim(),
                              };
                            },
                            decoration: const InputDecoration(
                              isDense: true,
                              hintText: 'Area 1',
                              hintStyle: TextStyle(  
                                color: CustomColors.grey,
                                fontSize: 12
                              ),
                              fillColor: Colors.white
                            ),
                            keyboardType: TextInputType.name,
                          ),
                        ),
                      ),
                      0.height20,
                      const Text(  
                        'Informasi Tambahan',
                        style: TextStyle(  
                          color: Colors.black,
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                        )
                      ),
                      0.height8,
                      SizedBox(
                        width: MediaQuery.of(context).size.width - 24,
                        height: 50,
                        child: ValueListenableBuilder(
                          valueListenable: formData,
                          builder: (_, val, child) => TextField(
                            controller: descController,
                            onChanged: (val) {
                              formData.value = {
                                ...formData.value,
                                'desc': val.trim(),
                              };
                            },
                            decoration: const InputDecoration(
                              isDense: true,
                              hintText: 'Masukan Informasi Tambahan',
                              hintStyle: TextStyle(  
                                color: CustomColors.grey,
                                fontSize: 12
                              ),
                              fillColor: Colors.white
                            ),
                            keyboardType: TextInputType.multiline,
                            minLines: 1,
                            maxLines: null,
                          ),
                        ),
                      ),
                      0.height20,
                      const Text(  
                        'Layanan yang tersedia',
                        style: TextStyle(  
                          color: Colors.black,
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                        )
                      ),
                      0.height8,
                      ...widget.categories.map((category) {
                        final List<Service> services = widget.allServices
                          .where((s) => s.categoryId == category.id)
                          .toList();
              
                        return BlocSelector<ServiceBloc, ServiceState, Set<String>>(
                          selector: (state) => state.categoryIds,
                          builder: (_, categoryIds) => CustomDropdownChecklist(  
                            id: category.id!,
                            title: '${category.category} (${services.length})',
                            items: services,
                            selectedIds: categoryIds,
                            onChanged: (val) {
                              context.read<ServiceBloc>().add(ServiceEvent.onCategoryIdsChange(id: val));
                            },
                          ),
                        );
                      }),
                      const SizedBox(height: 90 + 12)
                    ],
                  ),
                ),
              ),
            ),
            BlocSelector<ServiceBloc, ServiceState, StatusNow>(
              selector: (state) => state.status,
              builder: (_, status) => BlocSelector<ServiceBloc, ServiceState, Set<String>>(
                selector: (state) => state.categoryIds,
                builder: (_, categoryIds) => ValueListenableBuilder(
                  valueListenable: formData,
                  builder: (_, val, child) => BtnFooterFixed(  
                    text: 'Simpan',
                    textColor: Colors.white,
                    backgroundColor: (val['name']!.isNotEmpty && val['desc']!.isNotEmpty
                    && categoryIds.isNotEmpty) 
                      ? CustomColors.primaryColor
                      : CustomColors.grey,
                    onTap: () {
                      final area = Area(  
                        id: widget.area?.id,
                        name: val['name'],
                        desc: val['desc'],
                        allowedCategories: []
                      );
                  
                      context.read<ServiceBloc>().add(
                        widget.isAdd ? ServiceEvent.onAddArea(
                          area: area
                        ) : ServiceEvent.onEditArea(
                          area:area
                        )
                      );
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
            )
          ],
        )
      ),
    );
  }
}