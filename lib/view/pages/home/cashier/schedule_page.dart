import 'package:adminrocket/core/util.dart';
import 'package:adminrocket/model/area/area.dart';
import 'package:adminrocket/model/category_service/category_service.dart';
import 'package:adminrocket/model/holiday/holiday.dart';
import 'package:adminrocket/model/schedule/schedule.dart';
import 'package:adminrocket/view/blocs/service/service_bloc.dart';
import 'package:adminrocket/view/blocs/setting/setting_bloc.dart';
import 'package:adminrocket/view/widgets/buttons/btn_footer_fixed.dart';
import 'package:adminrocket/view/widgets/containers/container_notice.dart';
import 'package:adminrocket/view/widgets/overlays/show_alert.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:adminrocket/core/app_route/app_route.gr.dart';
import 'package:adminrocket/core/custom/custom_colors.dart';
import 'package:adminrocket/core/ext.dart';
import 'package:adminrocket/view/blocs/appointment/appointment_bloc.dart';
import 'package:adminrocket/view/widgets/calendar/calendar_fusion.dart';
import 'package:adminrocket/view/widgets/addition/status.dart';
import 'package:adminrocket/view/widgets/choose_custom/custom_dropdown.dart';
import 'package:adminrocket/view/widgets/overlays/show_calendar.dart';
import 'package:adminrocket/view/widgets/overlays/show_time.dart';

@RoutePage()
class SchedulePage extends StatefulWidget {
  final List<Area> areas;
  final List<CategoryService> categories;

  const SchedulePage({
    super.key,
    required this.areas,
    required this.categories
  });

  @override
  State<SchedulePage> createState() => _SchedulePageState();
}

class _SchedulePageState extends State<SchedulePage> {
  TextEditingController noteController = TextEditingController();

  @override
  void dispose() {
    noteController.dispose();
    
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final mandatoryCategoryIds = widget.categories
      .where((c) => c.isMandatory == true)
      .map((c) => c.id)
      .toSet();

    final nonMandatoryAreaNames = widget.areas
    .where((area) {
      final allowed = area.allowedCategories ?? [];
      return !allowed.any(
        (catId) => mandatoryCategoryIds.contains(catId),
      );
    })
    .map((area) => area.name)
    .toList();

    return BlocListener<AppointmentBloc, AppointmentState>(
      listener: (_, state) {
        switch (state.status) {
          case StatusNow.failure:
            showAlert(context, title: 'Perhatian', content: state.message);
            context.read<AppointmentBloc>().add(const AppointmentEvent.onResetStatus());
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
                child: Column(  
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      child: Row(  
                        children: [
                          const Text(  
                            'Jadwal Booking',
                            style: TextStyle(  
                              fontSize: 16,
                              fontWeight: FontWeight.bold
                            )
                          ),
                          const Spacer(flex: 1),
                          BlocSelector<SettingBloc, SettingState, List<Schedule>>(
                            selector: (state) => state.schedules,
                            builder: (_, schedules) => BlocSelector<AppointmentBloc, AppointmentState, DateTime?>(
                              selector: (state) => state.selectedDate,
                              builder: (_, selectedDate) => BlocSelector<SettingBloc, SettingState, List<Holiday>>(
                                selector: (state) => state.holidays,
                                builder: (_, holidays) => Status(
                                  holidays: holidays,
                                  schedules: schedules,
                                  selectedDate: selectedDate,
                                ),
                              ),
                            ),
                          )
                        ],
                      ),
                    ),
                    0.height20,
                    const CalendarFusion(
                      home: false,
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      child: ContainerNotice(  
                        notice: "${nonMandatoryAreaNames.join(', ')} akan terisi otomatis",
                      ),
                    ),
                    0.height24,
                    const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 12),
                      child: Text(  
                        'Pilih Jadwal & Area Booking',
                        style: TextStyle(  
                          fontSize: 16,
                          fontWeight: FontWeight.bold
                        )
                      ),
                    ),
                    0.height16,
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      child: Row(  
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          SizedBox(
                            width: (MediaQuery.of(context).size.width - 24 - 8) / 2,
                            child: const Text(  
                              'Tanggal',
                              style: TextStyle(  
                                fontSize: 12,
                                fontWeight: FontWeight.normal
                              )
                            ),
                          ),
                          SizedBox(
                            width: (MediaQuery.of(context).size.width - 24 - 8) / 2,
                            child: const Text(  
                              'Waktu',
                              style: TextStyle(  
                                fontSize: 12,
                                fontWeight: FontWeight.normal
                              )
                            ),
                          ),
                        ]
                      ),
                    ),
                    0.height8,
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      child: Row(  
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          BlocBuilder<ServiceBloc, ServiceState>(
                            builder: (_, state) => BlocSelector<SettingBloc, SettingState, List<Schedule>>(
                              selector: (state) => state.schedules,
                              builder: (_, schedules) => BlocSelector<SettingBloc, SettingState, List<Holiday>>(
                                selector: (state) => state.holidays,
                                builder: (_, holidays) => BlocSelector<AppointmentBloc, AppointmentState, DateTime?>(
                                  selector: (state) => state.date,
                                  builder: (_, date) => GestureDetector(
                                    onTap: () {
                                      showCalendar(
                                        context,
                                        onTap: (date) {
                                          context.read<AppointmentBloc>().add(AppointmentEvent.onDateChange(
                                            date: date
                                          ));
                              
                                          context.read<AppointmentBloc>().add(AppointmentEvent.onRecalculateSlots(
                                            categories: state.categories,
                                            areas: state.areas,
                                            schedules: schedules
                                          ));
                                        },
                                        isCheckTime: true,
                                        isAppt: true,
                                        holidays: holidays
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
                                            color: date != null 
                                            ? CustomColors.primaryColor : CustomColors.darkGrey,
                                            size: 18,
                                          ),
                                          0.width12,
                                          Text(  
                                            date != null ? DateFormat('dd/MM/yyyy').format(date) : 'DD / MM / YY'
                                          ),
                                        ],
                                      )
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                          BlocBuilder<ServiceBloc, ServiceState>(
                            builder: (_, serviceState) => BlocSelector<SettingBloc, SettingState, List<Schedule>>(
                              selector: (state) => state.schedules,
                              builder: (_, schedules) => BlocBuilder<AppointmentBloc, AppointmentState>(
                                builder: (_, apptState) {
                                  return GestureDetector(
                                    onTap: () {
                                      if(apptState.date == null || apptState.date!.isBefore(DateTime.now())) {
                                        showTime(
                                          context,
                                          onTap: (time) {
                                            context.read<AppointmentBloc>().add(
                                              AppointmentEvent.onTimeChange(time: time),
                                            );

                                            context.read<AppointmentBloc>().add(AppointmentEvent.onRecalculateSlots(
                                              categories: serviceState.categories,
                                              areas: serviceState.areas,
                                              schedules: schedules
                                            ));
                                          },
                                          minimumHour: DateTime.now().hour
                                        );
                                      } else if(apptState.date!.isAfter(DateTime.now())) {
                                        showTime(
                                          context,
                                          onTap: (time) {
                                            context.read<AppointmentBloc>().add(
                                              AppointmentEvent.onTimeChange(time: time),
                                            );
                            
                                            context.read<AppointmentBloc>().add(AppointmentEvent.onRecalculateSlots(
                                              categories: serviceState.categories,
                                              areas: serviceState.areas,
                                              schedules: schedules
                                            ));
                                          },
                                        );
                                      }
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
                                            Icons.query_builder_rounded,
                                            color: apptState.time != null 
                                            ? CustomColors.primaryColor : CustomColors.darkGrey,
                                            size: 18,
                                          ),
                                          0.width12,
                                          Text(  
                                            apptState.time != null ? DateFormat('HH:mm').format(apptState.time!) : '-'
                                          ),
                                        ],
                                      )
                                    ),
                                  );
                                }
                              ),
                            ),
                          )
                        ],
                      ),
                    ),
                    0.height12,
                    const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 12),
                      child: Text(  
                        'Area',
                        style: TextStyle(  
                          fontSize: 12,
                          fontWeight: FontWeight.normal
                        )
                      ),
                    ),
                    0.height8, 
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      child: BlocBuilder<ServiceBloc, ServiceState>(
                        builder: (_, state) => BlocSelector<SettingBloc, SettingState, List<Schedule>>(
                          selector: (state) => state.schedules,
                          builder: (_, schedules) => BlocSelector<AppointmentBloc, AppointmentState, Area?>(
                            selector: (state) => state.selectedArea,
                            builder: (_, selectedArea) {
                              final mandatoryAreas = widget.areas.where((area) {
                                final allowed = area.allowedCategories ?? [];
                                        
                                return allowed.any((catId) => mandatoryCategoryIds.contains(catId));
                              }).toList();
                                        
                              return CustomDropdown<Area>(
                                selectedItem: selectedArea,
                                onChanged: (area) {
                                  context.read<AppointmentBloc>().add(AppointmentEvent.onSelectedAreaChange(
                                    selectedArea: area
                                  ));
                          
                                  context.read<AppointmentBloc>().add(AppointmentEvent.onRecalculateSlots(
                                    categories: state.categories,
                                    areas: state.areas,
                                    schedules: schedules
                                  ));
                                },
                                hint: 'Pilih Area',
                                items: mandatoryAreas,
                                itemLabel: (area) => area.name!,
                              );
                            }
                          ),
                        ),
                      ),
                    ),
                    0.height16,
                    const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 12),
                      child: Text(  
                        'Notes',
                        style: TextStyle(  
                          fontSize: 16,
                          fontWeight: FontWeight.bold
                        )
                      ),
                    ),
                    const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 12),
                      child: Text(  
                        'Optional',
                        style: TextStyle(  
                          fontSize: 14,
                          fontWeight: FontWeight.normal
                        )
                      ),
                    ),
                    0.height8,
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      child: TextField(
                        controller: noteController,
                        decoration: const InputDecoration(
                          hintText: 'Example',
                          hintStyle: TextStyle(  
                            color: CustomColors.grey,
                            fontSize: 12
                          ),
                        ),
                        keyboardType: TextInputType.multiline,
                        minLines: 1,
                        maxLines: null,
                      ),
                    ),
                    const SizedBox(height: 90 + 12)
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: BlocBuilder<AppointmentBloc, AppointmentState>(
                builder: (_, state) => BtnFooterFixed(
                  text: 'Selanjutnya',
                  textColor: Colors.white,
                  backgroundColor: (state.date != null && state.time != null && state.selectedArea != null)
                    ? CustomColors.primaryColor : CustomColors.grey,
                  onTap: (state.date != null && state.time != null && state.selectedArea != null) 
                  ? () {
                    context.pushRoute(CheckoutRoute(
                      note: noteController.text,
                      slotKeys: state.slotKeys
                    ));
                  } : () {
                    showAlert(
                      context, 
                      title: 'Perhatian', 
                      content: 'Mohon untuk bisa memilih waktu dan tempat yang disediakan'
                    );
                  },
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}