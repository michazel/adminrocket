import 'package:adminrocket/core/custom/custom_svg.dart';
import 'package:adminrocket/core/util.dart';
import 'package:adminrocket/model/appt/appt.dart';
import 'package:adminrocket/model/area/area.dart';
import 'package:adminrocket/model/category_service/category_service.dart';
import 'package:adminrocket/model/holiday/holiday.dart';
import 'package:adminrocket/model/schedule/schedule.dart';
import 'package:adminrocket/view/blocs/service/service_bloc.dart';
import 'package:adminrocket/view/blocs/setting/setting_bloc.dart';
import 'package:adminrocket/view/widgets/calendar/calendar_header.dart';
import 'package:adminrocket/view/widgets/calendar/realtime_calendar.dart';
import 'package:adminrocket/view/widgets/overlays/show_detail_appt.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:adminrocket/core/custom/custom_colors.dart';
import 'package:adminrocket/core/ext.dart';
import 'package:adminrocket/view/blocs/appointment/appointment_bloc.dart';
import 'package:syncfusion_flutter_calendar/calendar.dart';

class CalendarFusion extends StatefulWidget {
  final Function(bool)? onSwipeLockChanged;
  final bool home;
  final bool isPadding;

  const CalendarFusion({
    super.key,
    required this.home,
    this.onSwipeLockChanged,
    this.isPadding = true
  });

  @override
  State<CalendarFusion> createState() => _CalendarFusionState();
}

class _CalendarFusionState extends State<CalendarFusion> {
  final CalendarController _controller = CalendarController();
  final now = DateTime.now();
  final day4 = DateTime.now().add(const Duration(days: 3));

  


  @override
  void initState() {
    super.initState();
    
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _controller.addPropertyChangedListener((String property) {
        if (property == 'displayDate') {
          final newDate = _controller.displayDate;
          if (newDate != null) {
            context.read<AppointmentBloc>().add(AppointmentEvent.onSelectedDateChange(
              selectedDate: DateTime(newDate.year, newDate.month, newDate.day)
            ));
          }
        }
      });
    });
  }

  @override
  void dispose() {
    _controller.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final List<DateTime> dates = List.generate(4, (i) =>DateTime.now().add(Duration(days: i)));

    return Column(
      children: [
        BlocSelector<AppointmentBloc, AppointmentState, DateTime?>(
          selector: (state) => state.selectedDate,
          builder: (_, selectedDate) {
            final date = selectedDate ?? DateTime.now();

            return Padding(
              padding: widget.isPadding ? const EdgeInsets.symmetric(horizontal: 12) : EdgeInsets.zero,
              child: CalendarHeader(  
                selectedDate: date,
                dates: dates,
                onTapBack: () {
                  final prev = date.subtract(const Duration(days: 1));
                  if (prev.isAfter(now.subtract(const Duration(days: 1)))) {
                    context.read<AppointmentBloc>().add(
                      AppointmentEvent.onSelectedDateChange(selectedDate: prev),
                    );
                    _controller.displayDate = DateTime(
                      prev.year, prev.month, prev.day, 8, 0
                    );
                  }
                },
                onTapNext: () {
                  final next = date.add(const Duration(days: 1));
                  if (next.isBefore(day4.add(const Duration(days: 1)))) {
                    context.read<AppointmentBloc>().add(
                      AppointmentEvent.onSelectedDateChange(selectedDate: next),
                    );
                    _controller.displayDate = DateTime(
                      next.year, next.month, next.day, 8, 0
                    );
                  }
                },
                onTapDate: (date) {
                  if (DateUtils.isSameDay(date, DateTime.now())) {
                    _controller.displayDate = DateTime(
                      now.year,
                      now.month,
                      now.day,
                      now.hour,
                      0,
                    );
                  } else {
                    _controller.displayDate = DateTime(
                      date.year,
                      date.month,
                      date.day,
                      8,
                      0,
                    );
                  }
                  
                  context.read<AppointmentBloc>().add(AppointmentEvent.onSelectedDateChange(
                    selectedDate: date
                  ));
                },
              ),
            );
          }
        ),
        0.height12,
        Padding(
          padding: const EdgeInsets.only(left: 12),
          child: Listener(
            onPointerDown: (widget.onSwipeLockChanged != null)
            ? (_) => widget.onSwipeLockChanged!(true) : null,  
            onPointerUp: (widget.onSwipeLockChanged != null)
            ? (_) => widget.onSwipeLockChanged!(false) : null,
            child: BlocSelector<AppointmentBloc, AppointmentState, DateTime?>(
              selector: (state) => state.selectedDate,
              builder: (_, selectedDate) => BlocSelector<ServiceBloc, ServiceState, List<Area>>(
                selector: (state) => state.areas,
                builder: (_, areas) => BlocSelector<ServiceBloc, ServiceState, List<CategoryService>>(
                  selector: (state) => state.categories,
                  builder: (_, categories) => BlocSelector<SettingBloc, SettingState, List<Schedule>>(
                    selector: (state) => state.schedules,
                    builder: (_, schedules) => BlocSelector<SettingBloc, SettingState, List<Holiday>>(
                      selector: (state) => state.holidays,
                      builder: (_, holidays) => BlocBuilder<AppointmentBloc, AppointmentState>(
                        builder: (_, stateAppts) {
                          final thirtyMinutesLater = now.add(const Duration(minutes: 30));
                          final activeAreas = areas
                            .where((a) => a.isActive == true).toList();       
                          final dataSource = RealtimeCalendar(stateAppts.appts, areas);
                          
                          return SizedBox(
                            height: areas.isEmpty ? 100 : areas.length * 70 + 10,
                            child: SfCalendar(
                              specialRegions: [
                                ...buildHolidayRegions(holidays),
                                ...buildWeeklyRegions(convertSchedules(schedules))
                              ],
                              controller: _controller,
                              initialDisplayDate: (selectedDate != null) 
                                ? selectedDate : DateTime(
                                now.year,
                                now.month,
                                now.day,
                                now.hour,
                                0,
                              ),
                              view: CalendarView.timelineDay,
                              onTap: widget.home ? null : (CalendarTapDetails details) {
                                List<dynamic> apptsInSlot = [];
                                final dt = details.date;
                                final resource = details.resource;
                                final appts = details.appointments;
                                final isApptTap =
                                  details.targetElement == CalendarElement.appointment &&
                                  (appts != null && appts.isNotEmpty);
                                final isCellWithAppointment = dataSource.appointments!.any((a) {
                                  final start = a.startTime;
                                  final end = a.endTime;
                                  final resources = a.resourceIds ?? [];
                                      
                                  return resources.contains(resource!.id) &&
                                        (dt!.isAtSameMomentAs(start) || (dt.isAfter(start) && dt.isBefore(end)));
                                });

                                if (dt == null || resource == null) return;
                                if (isApptTap || isCellWithAppointment) {
                                  context.read<AppointmentBloc>().add(const AppointmentEvent.onDateChange(
                                    date: null
                                  ));
                            
                                  context.read<AppointmentBloc>().add(const AppointmentEvent.onTimeChange(
                                    time: null
                                  ));
                            
                                  context.read<AppointmentBloc>().add(const AppointmentEvent.onSelectedAreaChange(
                                    selectedArea: null
                                  ));

                                  context.read<AppointmentBloc>().add(const AppointmentEvent.onSlotKeysChange(
                                    slotKeys: ['kosong']
                                  ));
                            
                                  return;
                                }
                            
                                final allAppts = dataSource.appointments ?? [];
                            
                                final apptsInResource = allAppts.where((appt) {
                                  return appt.resourceIds?.contains(resource.id) ?? false;
                                }).toList();
                            
                                final slotStart = DateTime(dt.year, dt.month, dt.day, dt.hour, dt.minute);
                                // final slotEnd = slotStart.add(const Duration(minutes: 30));

                                final tappedArea = areas.firstWhere(
                                  (a) => a.id == resource.id,
                                  orElse: () => const Area(), 
                                );
                            
                                if(stateAppts.slotKeys.isNotEmpty && stateAppts.slotKeys.first != 'kosong') {
                                  apptsInSlot = apptsInResource.where((appt) {
                                    final adjustedEnd = appt.endTime.subtract(const Duration(minutes: 1));
                                    final overlaps =
                                      appt.startTime.isBefore(parseSlotDateTime(stateAppts.slotKeys.last)) && adjustedEnd.isAfter(slotStart);
                                    return overlaps;
                                  }).toList();
                                }
                                final isAllowed = canSelectArea(tappedArea, categories);
                                      
                                if (apptsInSlot.isEmpty) {
                                  final start = slotStart;
                            
                                  context.read<AppointmentBloc>().add(AppointmentEvent.onDateChange(
                                    date: isAllowed ? DateTime(start.year, start.month, start.day) : null
                                  ));
                            
                                  context.read<AppointmentBloc>().add(AppointmentEvent.onTimeChange(
                                    time: isAllowed ? DateTime(1, 1, 1, start.hour, start.minute) : null
                                  ));
                            
                                  context.read<AppointmentBloc>().add(AppointmentEvent.onSelectedAreaChange(
                                    selectedArea: isAllowed ? tappedArea : null
                                  ));

                                  context.read<AppointmentBloc>().add(AppointmentEvent.onSlotKeysChange(
                                    slotKeys: isAllowed ? stateAppts.slotKeys : null
                                  ));

                                  context.read<AppointmentBloc>().add(AppointmentEvent.onRecalculateSlots(
                                    areas: areas,
                                    categories: categories,
                                    schedules: schedules
                                  ));
                                }
                              },
                              minDate: DateTime(
                                now.year,
                                now.month,
                                now.day,
                                widget.home ? 8 : thirtyMinutesLater.hour,
                                widget.home ? 0 : thirtyMinutesLater.minute,
                              ),
                              maxDate: DateTime(
                                day4.year,
                                day4.month,
                                day4.day,
                                21,
                                0,
                              ),
                              cellBorderColor: CustomColors.darkGrey.withValues(alpha: 0.5),
                              viewHeaderHeight: 0,
                              firstDayOfWeek: 2,
                              showCurrentTimeIndicator: true,
                              todayHighlightColor: CustomColors.primaryColor,
                              headerHeight: 0,
                              resourceViewSettings: ResourceViewSettings(
                                size: 65,
                                displayNameTextStyle: const TextStyle(fontSize: 14),
                                showAvatar: false,
                                visibleResourceCount: activeAreas.length
                              ),
                              dataSource: dataSource,
                              timeSlotViewSettings: TimeSlotViewSettings(
                                timeInterval: const Duration(minutes: 30),
                                timeFormat: 'HH:mm',
                                timeIntervalWidth: MediaQuery.of(context).size.width / 3.8,
                                startHour: 8,
                                endHour: 21,
                                nonWorkingDays: const [],
                              ),
                              selectionDecoration: BoxDecoration(
                                border: Border.all(
                                  color: CustomColors.primaryColor,
                                  width: 2
                                )
                              ),
                              resourceViewHeaderBuilder: (BuildContext context, ResourceViewHeaderDetails details) {
                                return Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    SvgPicture.asset(
                                      CustomSvg.areaFilled,
                                      height: 18,
                                      width: 18,
                                    ),
                                    0.width4,
                                    Text(
                                      details.resource.displayName,
                                      style: const TextStyle(
                                        fontSize: 12, 
                                        fontWeight: FontWeight.w500
                                      ),
                                      textAlign: TextAlign.center,
                                    ),
                                  ],
                                );
                              },
                              appointmentBuilder: (context, details) {
                                final Appointment appointment = details.appointments.first;
                                final Appt appt = appointment.id as Appt;
                                
                                return GestureDetector(
                                  onTap: () {
                                    showDetailAppt(
                                      context,
                                      appt: appt
                                    );
                                  },
                                  child: Container(
                                    margin: const EdgeInsets.only(top: 5, right: 2, left: 4),
                                    decoration: BoxDecoration(
                                      color: appointment.color,
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    padding: const EdgeInsets.all(8),
                                    alignment: Alignment.centerLeft,
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        Text(
                                          appointment.subject,
                                          style: const TextStyle(
                                            fontSize: 14, 
                                            fontWeight: FontWeight.bold
                                          ),
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                        Expanded(
                                          child: Row(  
                                            children: [
                                              const Icon(
                                                Icons.access_time_filled_rounded,
                                                size: 12,
                                              ),
                                              0.width4,
                                              Expanded(
                                                child: Text(
                                                  appointment.notes!,
                                                  style: const TextStyle(
                                                    fontSize: 12, 
                                                    fontWeight: FontWeight.normal
                                                  ),
                                                  overflow: TextOverflow.ellipsis,
                                                ),
                                              ),
                                            ],
                                          ),
                                        )
                                      ],
                                    ),
                                  ),
                                );
                              },
                            ),
                          );
                        }
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
        0.height16,
      ],
    );
  }
}

class AppointmentDataSource extends CalendarDataSource {
  AppointmentDataSource({
    required List<Appointment> source, 
    required List<CalendarResource> resources
  }) {
    appointments = source;
    this.resources = resources;
  }
}

List<TimeRegion> buildHolidayRegions(List<Holiday> holidays) {
  final regions = <TimeRegion>[];

  for (final h in holidays) {
    if (h.dateFrom == null || h.dateUntil == null) continue;

    final startDate = DateUtils.dateOnly(h.dateFrom!);
    final endDate   = DateUtils.dateOnly(h.dateUntil!);

    final dayDiff = endDate.difference(startDate).inDays;

    for (int i = 0; i <= dayDiff; i++) {
      final day = startDate.add(Duration(days: i));

      regions.add(
        TimeRegion(
          startTime: DateTime(day.year, day.month, day.day, 0, 0),
          endTime: DateTime(day.year, day.month, day.day, 23, 59),
          enablePointerInteraction: false,
          color: CustomColors.primaryColor.withValues(alpha: 0.3),
          text: h.title ?? h.desc ?? 'Tutup',
          textStyle: const TextStyle(
            fontSize: 50,
            fontWeight: FontWeight.bold,
            color: Colors.black54,
          ),
        ),
      );
    }
  }

  return regions;
}

List<CalendarResource> buildResources(List<Area>? areas) {
  if (areas == null) return [];

  return areas
    .where((a) => a.isActive == true) // hanya area aktif
    .map((a) => CalendarResource(
          id: a.id ?? '',
          displayName: a.name ?? 'Unknown',
          color: Colors.transparent, // bisa diganti sesuai kebutuhan
        ))
    .toList();
}

List<TimeRegion> buildWeeklyRegions(Map<int, Map<String, int>> hours) {
  final now = DateTime.now();
  final List<TimeRegion> regions = [];

  // hanya generate 7 hari ke depan
  for (int i = 0; i < 4; i++) {
    final date = now.add(Duration(days: i));
    final dayHours = hours[date.weekday]; // ambil jam utk hari itu

    if (dayHours != null) {
      final startHour = dayHours['start']!;
      final endHour = dayHours['end']!;

      // blok sebelum jam buka
      regions.add(
        TimeRegion(
          startTime: DateTime(date.year, date.month, date.day, 0, 0),
          endTime: DateTime(date.year, date.month, date.day, startHour, 0),
          enablePointerInteraction: false,
          color: Colors.grey.withValues(alpha: 0.2),
        ),
      );

      // blok setelah jam tutup
      regions.add(
        TimeRegion(
          startTime: DateTime(date.year, date.month, date.day, endHour, 0),
          endTime: DateTime(date.year, date.month, date.day, 23, 59),
          enablePointerInteraction: false,
          color: Colors.grey.withValues(alpha: 0.2),
        ),
      );
    }
  }

  return regions;
}
