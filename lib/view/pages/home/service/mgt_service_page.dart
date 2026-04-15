import 'package:adminrocket/core/custom/custom_colors.dart';
import 'package:adminrocket/core/custom/custom_svg.dart';
import 'package:adminrocket/core/ext.dart';
import 'package:adminrocket/core/util.dart';
import 'package:adminrocket/model/service/service.dart';
import 'package:adminrocket/view/blocs/service/service_bloc.dart';
import 'package:adminrocket/view/widgets/buttons/btn_footer_fixed.dart';
import 'package:adminrocket/view/widgets/choose_custom/custom_toggle.dart';
import 'package:adminrocket/view/widgets/overlays/show_success.dart';
import 'package:adminrocket/view/widgets/overlays/show_time.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:intl/intl.dart';

@RoutePage()
class MgtServicePage extends StatefulWidget {
  final String categoryId;
  final bool isAdd;
  final Service? service;

  const MgtServicePage({
    super.key,
    required this.categoryId,
    this.service,
    this.isAdd = false
  });

  @override
  State<MgtServicePage> createState() => _MgtServicePageState();
}

class _MgtServicePageState extends State<MgtServicePage> {
  TextEditingController nameController = TextEditingController();
  TextEditingController pointController = TextEditingController();
  TextEditingController smallPriceController = TextEditingController();
  TextEditingController mediumPriceController = TextEditingController();
  TextEditingController largePriceController = TextEditingController();

  final ValueNotifier<Map<String, dynamic>> formData = ValueNotifier({
    'name': '',
    'point': '',
    'smallPrice': '',
    'mediumPrice': '',
    'largePrice': '',
    'duration': null,
    'isRedeem': false,
    'isCompliment': false
  });

  @override
  void initState() {
    nameController = TextEditingController(text: widget.service?.name);
    smallPriceController = TextEditingController(text: widget.service?.price?['small'].toString());
    mediumPriceController = TextEditingController(text: widget.service?.price?['medium'].toString());
    largePriceController = TextEditingController(text: widget.service?.price?['large'].toString());
    pointController = TextEditingController(text: widget.service?.point.toString());

    final duration = widget.service?.duration;
    DateTime? time;
    if (duration != null) {
      time = DateTime(0, 1, 1, duration ~/ 60, duration % 60);
    }

    formData.value = {
      'name': widget.service?.name ?? '',
      'smallPrice': widget.service?.price?['small'].toString() ?? '',
      'mediumPrice': widget.service?.price?['medium'].toString() ?? '',
      'largePrice': widget.service?.price?['medium'].toString() ?? '',
      'point': widget.service?.point.toString() ?? '',
      'duration': time,
      'isRedeem': widget.service?.isRedeem ?? false,
      'isCompliment': widget.service?.isCompliment ?? false
    };

    super.initState();
  }

  @override
  void dispose() {
    nameController.dispose();
    smallPriceController.dispose();
    mediumPriceController.dispose();
    largePriceController.dispose();
    pointController.dispose();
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
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      0.height16,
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
                      TextField(
                        controller: nameController,
                        onChanged: (val) {
                          formData.value = {
                            ...formData.value,
                            'name': val.trim(),
                          };
                        },
                        decoration: const InputDecoration(
                          isDense: true,
                          hintText: 'Masukan nama layanan',
                          hintStyle: TextStyle(  
                            color: CustomColors.grey,
                            fontSize: 12
                          ),
                          contentPadding: EdgeInsets.symmetric(vertical: 8, horizontal: 16)
                        ),
                        keyboardType: TextInputType.name,
                      ),
                      0.height12,
                      Row(  
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          SizedBox(
                            width: (MediaQuery.of(context).size.width - 24 - 8) / 2,
                            child: const Text(  
                              'Time estimate',
                              style: TextStyle(  
                                fontSize: 12,
                                fontWeight: FontWeight.normal,
                                color: Colors.black,
                                decoration: TextDecoration.none,
                                fontFamily: 'Inter'
                              )
                            ),
                          ),
                          SizedBox(
                            width: (MediaQuery.of(context).size.width - 24 - 8) / 2,
                            child: const Text(  
                              'Point yang di dapat',
                              style: TextStyle(  
                                fontSize: 12,
                                fontWeight: FontWeight.normal,
                                color: Colors.black,
                                decoration: TextDecoration.none,
                                fontFamily: 'Inter'
                              )
                            ),
                          ),
                        ]
                      ),
                      0.height8,
                      Row(  
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          ValueListenableBuilder(
                            valueListenable: formData,
                            builder: (_, val, child) => GestureDetector(
                              onTap: () {
                                showTime(
                                  context,
                                  onTap: (time) {
                                    formData.value = {
                                      ...formData.value,
                                      'duration': time,
                                    };
                                  },
                                  isAllTime: true
                                );
                              },
                              child: Container(  
                                width: (MediaQuery.of(context).size.width - 24 - 8) / 2,
                                height: 34,
                                decoration: BoxDecoration(  
                                  borderRadius: BorderRadius.circular(8),
                                  border: Border.all(
                                    color: CustomColors.darkGrey,
                                    width: 0.8
                                  )
                                ),
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    0.width12,
                                    Icon(
                                      Icons.query_builder_rounded,
                                      color: val['duration'] != null 
                                      ? CustomColors.primaryColor : CustomColors.darkGrey,
                                      size: 18,
                                    ),
                                    0.width12,
                                    Text(  
                                      val['duration'] != null ? DateFormat('HH:mm').format(val['duration']) : '-',
                                      style: const TextStyle(  
                                        fontSize: 12,
                                        fontWeight: FontWeight.normal,
                                        color: Colors.black,
                                        decoration: TextDecoration.none,
                                        fontFamily: 'Inter'
                                      )
                                    ),
                                  ],
                                )
                              ),
                            ),
                          ),
                          ValueListenableBuilder(
                            valueListenable: formData,
                            builder: (_, val, child) => SizedBox(
                              width: (MediaQuery.of(context).size.width - 24 - 8) / 2,
                              height: 34,
                              child: TextField(
                                controller: pointController,
                                onChanged: (val) {
                                  formData.value = {
                                    ...formData.value,
                                    'point': val.trim(),
                                  };
                                },
                                decoration: InputDecoration(
                                  prefixIcon: Padding(
                                    padding: const EdgeInsets.only(top: 8, bottom: 8, left: 12, right: 4),
                                    child: SvgPicture.asset(
                                      val['point'] != '' ? CustomSvg.coin
                                      : CustomSvg.coinInactive,
                                      height: 20,
                                      width: 20,
                                    ),
                                  ),
                                  prefixIconConstraints: const BoxConstraints(
                                    minWidth: 24,
                                    minHeight: 24,
                                  ),
                                  isDense: true,
                                  hintText: '--',
                                  hintStyle: const TextStyle(  
                                    color: CustomColors.grey,
                                    fontSize: 12
                                  ),
                                  contentPadding: const EdgeInsets.only(top: 2, bottom: 2, right: 12)
                                ),
                                keyboardType: TextInputType.number,
                                inputFormatters: [
                                  FilteringTextInputFormatter.digitsOnly,
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                      0.height16,
                      const Text(  
                        'Harga per ukuran',
                        style: TextStyle(  
                          fontSize: 14,
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                          decoration: TextDecoration.none,
                          fontFamily: 'Inter'
                        )
                      ),
                      0.height8,
                      const Text(  
                        'Small',
                        style: TextStyle(  
                          fontSize: 12,
                          color: Colors.black,
                          fontWeight: FontWeight.normal,
                          decoration: TextDecoration.none,
                          fontFamily: 'Inter'
                        )
                      ),
                      0.height8,
                      ValueListenableBuilder(
                        valueListenable: formData,
                        builder: (_, val, child) => TextField(
                          controller: smallPriceController,
                          onChanged: (val) {
                            formData.value = {
                              ...formData.value,
                              'smallPrice': val.trim(),
                            };
                          },
                          decoration: InputDecoration(
                            prefixIcon: Padding(
                              padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
                              child: SvgPicture.asset(
                                val['smallPrice'] != '' ? CustomSvg.moneyActive
                                : CustomSvg.money,
                                height: 24,
                                width: 24,
                              ),
                            ),
                            isDense: true,
                            contentPadding: const EdgeInsets.only(top: 2, bottom: 2, right: 12),
                            prefixIconConstraints: const BoxConstraints(
                              minWidth: 28,
                              minHeight: 28,
                            ),
                            hint: const Text(
                              '50.000',
                              style: TextStyle(  
                                fontSize: 12,
                                color: Colors.grey,
                              )
                            ),
                          ),
                          keyboardType: TextInputType.number,
                          inputFormatters: [
                            FilteringTextInputFormatter.digitsOnly,
                            formatUang()
                          ],
                          style: const TextStyle(
                            fontSize: 12,
                            color: Colors.black,
                          ),
                          
                        ),
                      ),
                      0.height12,
                      const Text(  
                        'Medium',
                        style: TextStyle(  
                          fontSize: 12,
                          color: Colors.black,
                          fontWeight: FontWeight.normal,
                          decoration: TextDecoration.none,
                          fontFamily: 'Inter'
                        )
                      ),
                      0.height8,
                      ValueListenableBuilder(
                        valueListenable: formData,
                        builder: (_, val, child) => TextField(
                          controller: mediumPriceController,
                          onChanged: (val) {
                            formData.value = {
                              ...formData.value,
                              'mediumPrice': val.trim(),
                            };
                          },
                          decoration: InputDecoration(
                            prefixIcon: Padding(
                              padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
                              child: SvgPicture.asset(
                                val['mediumPrice'] != '' ? CustomSvg.moneyActive
                                : CustomSvg.money,
                                height: 22,
                                width: 22,
                              ),
                            ),
                            isDense: true,
                            prefixIconConstraints: const BoxConstraints(
                              minWidth: 28,
                              minHeight: 28,
                            ),
                            contentPadding: const EdgeInsets.only(top: 2, bottom: 2, right: 12),
                            hint: const Text(
                              '50.000',
                              style: TextStyle(  
                                fontSize: 12,
                                color: Colors.grey,
                              )
                            ),
                          ),
                          keyboardType: TextInputType.number,
                          inputFormatters: [
                            FilteringTextInputFormatter.digitsOnly,
                            formatUang()
                          ],
                          style: const TextStyle(
                            fontSize: 12,
                            color: Colors.black,
                          ),
                          
                        ),
                      ),
                      0.height12,
                      const Text(  
                        'Large',
                        style: TextStyle(  
                          fontSize: 12,
                          color: Colors.black,
                          fontWeight: FontWeight.normal,
                          decoration: TextDecoration.none,
                          fontFamily: 'Inter'
                        )
                      ),
                      0.height8,
                      ValueListenableBuilder(
                        valueListenable: formData,
                        builder: (_, val, child) => TextField(
                          controller: largePriceController,
                          onChanged: (val) {
                            formData.value = {
                              ...formData.value,
                              'largePrice': val.trim(),
                            };
                          },
                          decoration: InputDecoration(
                            prefixIcon: Padding(
                              padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
                              child: SvgPicture.asset(
                                val['largePrice'] != '' ? CustomSvg.moneyActive
                                : CustomSvg.money,
                                height: 22,
                                width: 22,
                              ),
                            ),
                            isDense: true,
                            prefixIconConstraints: const BoxConstraints(
                              minWidth: 28,
                              minHeight: 28,
                            ),
                            contentPadding: const EdgeInsets.only(top: 2, bottom: 2, right: 12),
                            hint: const Text(
                              '50.000',
                              style: TextStyle(  
                                fontSize: 12,
                                color: Colors.grey,
                              )
                            ),
                          ),
                          keyboardType: TextInputType.number,
                          inputFormatters: [
                            FilteringTextInputFormatter.digitsOnly,
                            formatUang()
                          ],
                          style: const TextStyle(
                            fontSize: 12,
                            color: Colors.black,
                          ),
                          
                        ),
                      ),
                      0.height16,
                      Row(  
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(  
                            'Redeem Point',
                            style: TextStyle(  
                              fontSize: 12,
                              fontWeight: FontWeight.normal,
                              color: Colors.black,
                              decoration: TextDecoration.none,
                              fontFamily: 'Inter'
                            )
                          ),
                          ValueListenableBuilder(
                            valueListenable: formData,
                            builder: (_, val, child) => CustomToggle(  
                              id: '',
                              selectedIds: const {},
                              isActive: val['isRedeem'],
                              onChange: (val) {
                                formData.value = {
                                  ...formData.value,
                                  'isRedeem': val,
                                };
                              },
                            ),
                          )
                        ]
                      ),
                      0.height12,
                      Row(  
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(  
                            'Compliment',
                            style: TextStyle(  
                              fontSize: 12,
                              fontWeight: FontWeight.normal,
                              color: Colors.black,
                              decoration: TextDecoration.none,
                              fontFamily: 'Inter'
                            )
                          ),
                          ValueListenableBuilder(
                            valueListenable: formData,
                            builder: (_, val, child) => CustomToggle(  
                              id: '',
                              selectedIds: const {},
                              isActive: val['isCompliment'],
                              onChange: (val) {
                                formData.value = {
                                  ...formData.value,
                                  'isCompliment': val,
                                };
                              },
                            ),
                          )
                        ]
                      ),
                      const SizedBox(height: 90 + 12)
                    ],
                  )
                )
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
                    backgroundColor: (val['name']!.isNotEmpty && val['smallPrice']!.isNotEmpty 
                    && val['mediumPrice']!.isNotEmpty && val['largePrice']!.isNotEmpty && val['point']!.isNotEmpty
                    && val['duration'] != null) 
                      ? CustomColors.primaryColor
                      : CustomColors.grey,
                    onTap: () {
                      final time = (val['duration'] as DateTime?);
                      final service = Service(  
                        id: widget.service?.id,
                        name: val['name'],
                        duration: (time == null) ? null : time.hour * 60 + time.minute,
                        point: int.tryParse(val['point']),
                        isRedeem: val['isRedeem'],
                        isCompliment: val['isCompliment'],
                        price: {
                          'small': int.tryParse((val['smallPrice'] as String).replaceAll('.', '')) ?? 0,
                          'medium': int.tryParse((val['mediumPrice'] as String).replaceAll('.', '')) ?? 0,
                          'large': int.tryParse((val['largePrice'] as String).replaceAll('.', '')) ?? 0
                        }
                      );
                  
                      context.read<ServiceBloc>().add(
                        widget.isAdd ? ServiceEvent.onAddService(
                          service: service,
                          categoryid: widget.categoryId
                        ) : ServiceEvent.onEditService(
                          service: service,
                          categoryid: widget.categoryId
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