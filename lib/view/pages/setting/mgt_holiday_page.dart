import 'package:adminrocket/core/custom/custom_colors.dart';
import 'package:adminrocket/core/ext.dart';
import 'package:adminrocket/core/util.dart';
import 'package:adminrocket/model/holiday/holiday.dart';
import 'package:adminrocket/view/blocs/setting/setting_bloc.dart';
import 'package:adminrocket/view/widgets/buttons/btn_footer_fixed.dart';
import 'package:adminrocket/view/widgets/containers/container_notice.dart';
import 'package:adminrocket/view/widgets/overlays/show_calendar_range.dart';
import 'package:adminrocket/view/widgets/overlays/show_success.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';

@RoutePage()
class MgtHolidayPage extends StatefulWidget {
  final Holiday? holiday;
  final bool isAdd;

  const MgtHolidayPage({
    super.key,
    this.holiday,
    this.isAdd = false
  });

  @override
  State<MgtHolidayPage> createState() => _MgtHolidayPageState();
}

class _MgtHolidayPageState extends State<MgtHolidayPage> {
  TextEditingController titleController = TextEditingController();
  TextEditingController descController = TextEditingController();

  final ValueNotifier<Map<String, dynamic>> formData = ValueNotifier({
    'title': '',
    'desc': '',
    'selectedDate': null,
    'mode': 0
  });

  @override
  void initState() {
    titleController = TextEditingController(text: widget.holiday?.title);
    descController = TextEditingController(text: widget.holiday?.desc);

    formData.value = {
      'title': widget.holiday?.title ?? '',
      'desc': widget.holiday?.desc ?? '',
      'selectedDate': PickerDateRange(widget.holiday?.dateFrom, widget.holiday?.dateUntil)
    };

    super.initState();
  }

  @override
  void dispose() {
    titleController.dispose();
    descController.dispose();
    formData.dispose();
    
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<SettingBloc, SettingState>(
      listener: (_, state) {
        switch (state.status) {
          case StatusNow.successCreate:
            showSuccess(context, content: state.message);
            context.router.maybePop();
            context.read<SettingBloc>().add(const SettingEvent.onResetStatus());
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
                        'Judul',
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
                        child: TextField(
                          controller: titleController,
                          onChanged: (val) {
                            formData.value = {
                              ...formData.value,
                              'title': val,
                            };
                          },
                          decoration: const InputDecoration(
                            isDense: true,
                            hintText: 'Masukan Judul',
                            hintStyle: TextStyle(  
                              color: CustomColors.grey,
                              fontSize: 12
                            ),
                            fillColor: Colors.white
                          ),
                          keyboardType: TextInputType.name,
                        ),
                      ),
                      0.height20,
                      const Text(  
                        'Pilih Tanggal',
                        style: TextStyle(  
                          fontSize: 14,
                          color: Colors.black,
                          fontWeight: FontWeight.bold
                        )
                      ),
                      0.height12,
                      Row(  
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          SizedBox(
                            width: (MediaQuery.of(context).size.width - 24 - 8) / 2,
                            child: const Text(  
                              'Dari Tanggal',
                              style: TextStyle(  
                                fontSize: 12,
                                fontWeight: FontWeight.normal
                              )
                            ),
                          ),
                          SizedBox(
                            width: (MediaQuery.of(context).size.width - 24 - 8) / 2,
                            child: const Text(  
                              'Sampai Tanggal',
                              style: TextStyle(  
                                fontSize: 12,
                                fontWeight: FontWeight.normal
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
                                showCalendarRange(
                                  context,
                                  onTap: (data) {
                                    formData.value = {
                                      ...formData.value,
                                      'selectedDate': data['range'],
                                      'mode': data['type']
                                    };
                                  },
                                  minimumDate: DateTime.now().add(const Duration(days: 4))
                                );
                              },
                              child: Container(  
                                width: (MediaQuery.of(context).size.width - 24 - 8) / 2,
                                height: 34,
                                decoration: BoxDecoration(  
                                  borderRadius: BorderRadius.circular(8),
                                  border: Border.all(
                                    color: CustomColors.darkGrey,
                                    width: 0.5
                                  )
                                ),
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    0.width12,
                                    Icon(
                                      Icons.calendar_today_rounded,
                                      color: (val['selectedDate'] as PickerDateRange).startDate != null
                                      ? CustomColors.primaryColor : CustomColors.darkGrey,
                                      size: 18,
                                    ),
                                    0.width12,
                                    Text(  
                                      (val['selectedDate'] as PickerDateRange).startDate != null 
                                      ? DateFormat('dd/MM/yyyy').format((val['selectedDate'] as PickerDateRange).startDate!) 
                                      : 'DD / MM / YY'
                                    ),
                                  ],
                                )
                              ),
                            ),
                          ),
                          ValueListenableBuilder(
                            valueListenable: formData,
                            builder: (_, val, child) => GestureDetector(
                              onTap: () {
                                showCalendarRange(
                                  context,
                                  onTap: (data) {
                                    formData.value = {
                                      ...formData.value,
                                      'selectedDate': data['range'],
                                      'mode': data['type']
                                    };
                                  },
                                  minimumDate: DateTime.now().add(const Duration(days: 4))
                                );
                              },
                              child: Container(  
                                width: (MediaQuery.of(context).size.width - 24 - 8) / 2,
                                height: 34,
                                decoration: BoxDecoration(  
                                  borderRadius: BorderRadius.circular(8),
                                  border: Border.all(
                                    color: CustomColors.darkGrey,
                                    width: 0.5
                                  )
                                ),
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    0.width12,
                                    Icon(
                                      Icons.calendar_today_rounded,
                                      color: (val['selectedDate'] as PickerDateRange).endDate != null
                                      ? CustomColors.primaryColor : CustomColors.darkGrey,
                                      size: 18,
                                    ),
                                    0.width12,
                                    Text(  
                                      (val['selectedDate'] as PickerDateRange).endDate != null 
                                      ? DateFormat('dd/MM/yyyy').format((val['selectedDate'] as PickerDateRange).endDate!) 
                                      : 'DD / MM / YY'
                                    ),
                                  ],
                                )
                              ),
                            ),
                          ),
                        ],
                      ),
                      0.height20,
                      const Text(  
                        'Keterangan',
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
                        child: TextField(
                          controller: descController,
                          onChanged: (val) {
                            formData.value = {
                              ...formData.value,
                              'desc': val,
                            };
                          },
                          decoration: const InputDecoration(
                            isDense: true,
                            hintText: 'Masukan Keterangan',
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
                      0.height8,
                      ValueListenableBuilder(
                        valueListenable: formData, 
                        builder: (_, val, child) => (val['selectedDate'] != null 
                          && val['title'].trim().isNotEmpty && val['desc'].trim().isNotEmpty) 
                        ? const SizedBox.shrink() : const Text(
                          'Semua field harus diisi',
                          style: TextStyle(  
                            fontSize: 12,
                            color: CustomColors.primaryColor,
                            fontWeight: FontWeight.normal
                          )
                        )
                      ),
                      0.height12,
                      const ContainerNotice(  
                        notice: 'Atur tanggal libur minimal 4 hari ke depan',
                      ),
                      const SizedBox(height: 90 + 12)
                    ],
                  ),
                ),
              ),
            ),
            BlocSelector<SettingBloc, SettingState, StatusNow>(
              selector: (state) => state.status,
              builder: (_, status) => ValueListenableBuilder(
                valueListenable: formData,
                builder: (_, val, child) => BtnFooterFixed(  
                  text: 'Simpan',
                  textColor: Colors.white,
                  backgroundColor: (val['selectedDate'] != null 
                  && val['title'].trim().isNotEmpty && val['desc'].trim().isNotEmpty) 
                    ? CustomColors.primaryColor
                    : CustomColors.grey,
                  onTap: status == StatusNow.loading ? null : () {
                    final holiday = Holiday(  
                        id: widget.holiday?.id,
                        title: val['title'],
                        desc: val['desc'],
                        dateFrom: (val['selectedDate'] as PickerDateRange).startDate,
                        dateUntil: (val['selectedDate'] as PickerDateRange).endDate,
                      );
      
                    context.read<SettingBloc>().add(
                      widget.isAdd ? SettingEvent.onAddHoliday(
                        holiday: holiday
                      ) : SettingEvent.onEditHoliday(
                        holiday: holiday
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
            )
          ],
        )
      ),
    );
  }
}