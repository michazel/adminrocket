import 'package:adminrocket/core/custom/custom_svg.dart';
import 'package:adminrocket/core/util.dart';
import 'package:adminrocket/model/category_service/category_service.dart';
import 'package:adminrocket/view/blocs/service/service_bloc.dart';
import 'package:adminrocket/view/widgets/choose_custom/custom_radio.dart';
import 'package:adminrocket/view/widgets/overlays/show_alert.dart';
import 'package:flutter/material.dart';
import 'package:adminrocket/core/custom/custom_colors.dart';
import 'package:adminrocket/core/ext.dart';
import 'package:adminrocket/view/widgets/buttons/btn.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';

void showCuCategory(
  BuildContext context, {
    CategoryService? category,
    bool isAdd = false,
  }) async {
  final TextEditingController nameController = TextEditingController(text: category?.category);
  final serviceBloc = context.read<ServiceBloc>();
  final ValueNotifier<Map<String, dynamic>> formData = ValueNotifier({
    'category': category?.category ?? '',
    'choose': category?.choose ?? '',
    'isMandatory': (category?.isMandatory == null) ? '' 
    : (category!.isMandatory!) ? 'Wajib' : 'Optional',
  });

  await showGeneralDialog(
    context: context,
    barrierDismissible: true,
    barrierLabel: 'Dismiss',
    barrierColor: Colors.black.withValues(alpha: 0.15), 
    transitionDuration: const Duration(milliseconds: 200),
    pageBuilder: (_, __, ___) => BlocProvider.value(
      value: serviceBloc,
      child: Center(
        child: Container(
          width: MediaQuery.of(context).size.width - 48,
          decoration: BoxDecoration(  
            color: Colors.white,
            borderRadius: BorderRadius.circular(12)
          ),
          child: Padding(  
            padding: const EdgeInsets.all(24),
            child: Column(  
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(  
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(  
                      isAdd ? 'Tambah kategori' : 'Edit kategori',
                      style: const TextStyle(  
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        color: Colors.black,
                        decoration: TextDecoration.none,
                        fontFamily: 'Inter'
                      )
                    ),
                    GestureDetector(
                      onTap: () {
                        Navigator.of(context, rootNavigator: true).pop();
                      },
                      child: SvgPicture.asset(
                        CustomSvg.cancel,
                        height: 22,
                        width: 22,
                      )
                    )
                  ],
                ),
                0.height16,
                Container(  
                  width: MediaQuery.of(context).size.width - 48 - 48,
                  height: 1,
                  color: CustomColors.grey,
                ),
                0.height24,
                const Text(  
                  'Nama Layanan',
                  style: TextStyle(  
                    fontSize: 12,
                    color: Colors.black,
                    fontWeight: FontWeight.normal,
                    decoration: TextDecoration.none,
                    fontFamily: 'Inter'
                  )
                ),
                0.height8,
                Material(
                  color: Colors.transparent,
                  child: TextField(
                    controller: nameController,
                    onChanged: (val) {
                      formData.value = {
                        ...formData.value,
                        'category': val.trim(),
                      };
                    },
                    decoration: const InputDecoration(
                      isDense: true,
                      hintText: 'Contoh: Cuci Body',
                      hintStyle: TextStyle(  
                        color: CustomColors.grey,
                        fontSize: 12
                      ),
                      contentPadding: EdgeInsets.symmetric(vertical: 8, horizontal: 16)
                    ),
                    keyboardType: TextInputType.name,
                  ),
                ),
                0.height12,
                const Text(  
                  'Kewajiban Pemilihan',
                  style: TextStyle(  
                    fontSize: 12,
                    color: Colors.black,
                    fontWeight: FontWeight.normal,
                    decoration: TextDecoration.none,
                    fontFamily: 'Inter'
                  )
                ),
                0.height8,
                Row(  
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    GestureDetector(
                      onTap: () {
                        formData.value = {
                          ...formData.value,
                          'isMandatory': 'Wajib',
                        };
                      },
                      child: Container(
                        width: (MediaQuery.of(context).size.width - 48 - 48 - 8) / 2,
                        color: Colors.transparent,
                        child: Row(  
                          children: [
                            ValueListenableBuilder(
                              valueListenable: formData,
                              builder: (_, val, child) => CustomRadio(  
                                id: 'Wajib',
                                groupValue: val['isMandatory'],
                                onChanged: (val) {
                                  formData.value = {
                                    ...formData.value,
                                    'isMandatory': val,
                                  };
                                },
                              ),
                            ),
                            0.width8,
                            const Text(  
                              'Wajib',
                              style: TextStyle(  
                                fontSize: 12,
                                color: Colors.black,
                                fontWeight: FontWeight.normal,
                                decoration: TextDecoration.none,
                                fontFamily: 'Inter'
                              )
                            ),
                          ],
                        )
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        formData.value = {
                          ...formData.value,
                          'isMandatory': 'Optional',
                        };
                      },
                      child: Container(
                        width: (MediaQuery.of(context).size.width - 48 - 48 - 8) / 2,
                        color: Colors.transparent,
                        child: Row(  
                          children: [
                            ValueListenableBuilder(
                              valueListenable: formData,
                              builder: (_, val, child) => CustomRadio(  
                                id: 'Optional',
                                groupValue: val['isMandatory'],
                                onChanged: (val) {
                                  formData.value = {
                                    ...formData.value,
                                    'isMandatory': val,
                                  };
                                },
                              ),
                            ),
                            0.width8,
                            const Text(  
                              'Optional',
                              style: TextStyle(  
                                fontSize: 12,
                                color: Colors.black,
                                fontWeight: FontWeight.normal,
                                decoration: TextDecoration.none,
                                fontFamily: 'Inter'
                              )
                            ),
                          ],
                        )
                      ),
                    ),
                  ]
                ),
                0.height12,
                const Text(  
                  'Jenis Pemilihan',
                  style: TextStyle(  
                    fontSize: 12,
                    color: Colors.black,
                    fontWeight: FontWeight.normal,
                    decoration: TextDecoration.none,
                    fontFamily: 'Inter'
                  )
                ),
                0.height8,
                Row(  
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    GestureDetector(
                      onTap: () {
                        formData.value = {
                          ...formData.value,
                          'choose': 'Checkbox',
                        };
                      },
                      child: Container(
                        width: (MediaQuery.of(context).size.width - 48 - 48 - 8) / 2,
                        color: Colors.transparent,
                        child: Row(  
                          children: [
                            ValueListenableBuilder(
                              valueListenable: formData,
                              builder: (_, val, child) => CustomRadio(  
                                id: 'Checkbox',
                                groupValue: val['choose'],
                                onChanged: (val) {
                                  formData.value = {
                                    ...formData.value,
                                    'choose': val,
                                  };
                                },
                              ),
                            ),
                            0.width8,
                            const Text(  
                              'Checkbox',
                              style: TextStyle(  
                                fontSize: 12,
                                color: Colors.black,
                                fontWeight: FontWeight.normal,
                                decoration: TextDecoration.none,
                                fontFamily: 'Inter'
                              )
                            ),
                          ],
                        )
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        formData.value = {
                          ...formData.value,
                          'choose': 'Radio',
                        };
                      },
                      child: Container(
                        width: (MediaQuery.of(context).size.width - 48 - 48 - 8) / 2,
                        color: Colors.transparent,
                        child: Row(  
                          children: [
                            ValueListenableBuilder(
                              valueListenable: formData,
                              builder: (_, val, child) => CustomRadio(  
                                id: 'Radio',
                                groupValue: val['choose'],
                                onChanged: (val) {
                                  formData.value = {
                                    ...formData.value,
                                    'choose': val,
                                  };
                                },
                              ),
                            ),
                            0.width8,
                            const Text(  
                              'Radio Button',
                              style: TextStyle(  
                                fontSize: 12,
                                color: Colors.black,
                                fontWeight: FontWeight.normal,
                                decoration: TextDecoration.none,
                                fontFamily: 'Inter'
                              )
                            ),
                          ],
                        )
                      ),
                    ),
                  ]
                ),
                0.height20,
                Row(  
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Btn(  
                      width: (MediaQuery.of(context).size.width - 48 - 48 - 8) / 2,
                      colorBtn: CustomColors.primaryColor,
                      text: 'Batal',
                      textColor: Colors.white,
                      fontSize: 12,
                      borderRadius: BorderRadius.circular(12),
                      onTap: () => Navigator.of(context, rootNavigator: true).pop()
                    ),
                    BlocSelector<ServiceBloc, ServiceState, StatusNow>(
                      selector: (state) => state.status,
                      builder: (_, status) => ValueListenableBuilder(
                        valueListenable: formData,
                        builder: (_, val, child) => Btn(  
                          width: (MediaQuery.of(context).size.width - 48 - 48 - 8) / 2,
                          colorBtn: Colors.white,
                          text: 'Simpan',
                          textColor: CustomColors.primaryColor,
                          fontSize: 12,
                          borderRadius: BorderRadius.circular(12),
                          borderBtn: Border.all(
                            color: CustomColors.primaryColor,
                            width: 1
                          ),
                          onTap: status != StatusNow.loading && val['category'] != null
                          && val['choose'] != null && val['isMandatory'] != null ? () {
                            final categoryNew = CategoryService(
                              id: category?.id,
                              category: val['category'],
                              choose: val['choose'],
                              isMandatory: val['isMandatory'] == 'Wajib' ? true : false 
                            );

                            serviceBloc.add(isAdd ? ServiceEvent.onAddCategory(
                              category: categoryNew
                            ) : ServiceEvent.onEditCategory(
                              category: categoryNew
                            ));

                            Navigator.of(context, rootNavigator: true).pop();
                          } : () {
                            showAlert(
                              context, 
                              title: 'Perhatian', 
                              content: 'Mohon untuk bisa mengisi form yang telah disediakan'
                            );
                          },
                          child: status == StatusNow.loading ? const SizedBox(
                            height: 20,
                            width: 20,
                            child: CircularProgressIndicator(
                              color: CustomColors.primaryColor
                            ),
                          ) : null
                        ),
                      ),
                    )
                  ]
                )
              ],
            )
          )
        ),
      ),
    ),
  ).then((_) {
    Future.delayed(const Duration(milliseconds: 300), () {
      nameController.dispose();
      formData.dispose();
    });
    if(context.mounted) {
      context.read<ServiceBloc>().add(const ServiceEvent.onResetIds());
      context.read<ServiceBloc>().add(const ServiceEvent.onResetStatus());
    }
  });
}