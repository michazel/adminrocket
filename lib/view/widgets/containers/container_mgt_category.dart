import 'package:adminrocket/core/app_route/app_route.gr.dart';
import 'package:adminrocket/core/custom/custom_colors.dart';
import 'package:adminrocket/core/custom/custom_svg.dart';
import 'package:adminrocket/core/ext.dart';
import 'package:adminrocket/model/category_service/category_service.dart';
import 'package:adminrocket/view/blocs/service/service_bloc.dart';
import 'package:adminrocket/view/widgets/choose_custom/custom_checklist.dart';
import 'package:adminrocket/view/widgets/overlays/show_cu_category.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';

class ContainerMgtCategory extends StatelessWidget {
  final CategoryService category;
  final String title;
  final Set<String> categoryIds;
  final void Function() onLongPress;
  final void Function() onTap;
  final bool isSelectionMode;
  final bool readOnly;
  final String size;

  const ContainerMgtCategory({
    super.key,
    required this.category,
    required this.title,
    required this.categoryIds,
    required this.onLongPress,
    required this.onTap,
    required this.isSelectionMode,
    required this.readOnly,
    required this.size
  });

  @override
  Widget build(BuildContext context) {
    final isSelected = categoryIds.contains(category.id);

    return GestureDetector(
      onLongPress: readOnly ? null : onLongPress,
      onTap: readOnly ? null : onTap,
      child: Container(
        width: MediaQuery.of(context).size.width - 24,
        decoration: BoxDecoration(
          color: isSelected 
            ? CustomColors.primaryColor.withValues(alpha: 0.3) 
            : Colors.transparent,
          borderRadius: BorderRadius.circular(8)
        ),
        child: Row(  
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            if(isSelectionMode) Padding(
              padding: const EdgeInsets.only(left: 8, bottom: 4),
              child: CustomChecklist(
                id: category.id!, 
                selectedIds: categoryIds, 
                onChanged: (val) {
                  context.read<ServiceBloc>().add(ServiceEvent.onCategoryIdsChange(id: val));
                }
              ),
            ),
            AnimatedPadding(
              duration: const Duration(milliseconds: 300),
              padding: isSelectionMode ? const EdgeInsets.only(left: 12) : EdgeInsets.zero,
              child: Text(  
                title,
                style: const TextStyle(  
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: Colors.black
                ),
              ),
            ),
            const Spacer(flex: 1),
            if(!readOnly) GestureDetector(
              onTap: isSelectionMode 
              ? () {
                showCuCategory(
                  context, 
                  category: category
                );
              } 
              : () {
                context.pushRoute(MgtServiceRoute(
                  categoryId: category.id!,
                  isAdd: true
                ));
              },
              child: Container(  
                height: 36,
                padding: const EdgeInsets.only(right: 4),
                color: Colors.transparent,
                child: Row(  
                  children: [
                    isSelectionMode ? SvgPicture.asset(
                      CustomSvg.pencil,
                      height: 14,
                      width: 14,
                    ) : const Icon(
                      Icons.add,
                      color: CustomColors.primaryColor
                    ),
                    0.width4,
                    Text(  
                      isSelectionMode ? 'Edit' : 'Tambah',
                      style: const TextStyle(  
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: CustomColors.primaryColor
                      )
                    )
                  ],
                )
              ),
            )
          ]
        ),
      ),
    );
  }
}