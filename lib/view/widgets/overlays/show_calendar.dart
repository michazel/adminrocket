import 'package:adminrocket/core/util.dart';
import 'package:adminrocket/model/holiday/holiday.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:adminrocket/core/custom/custom_colors.dart';
import 'package:adminrocket/core/ext.dart';
import 'package:adminrocket/view/blocs/appointment/appointment_bloc.dart';
import 'package:adminrocket/view/widgets/buttons/btn.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';

void showCalendar(BuildContext context, {
  required final void Function(DateTime) onTap,
  final bool isCheckTime = false,
  final bool isAppt = false,
  final DateTime? minimumDate,
  final List<Holiday>? holidays
}) async {
  final now = DateTime.now();
  final day4 = DateTime.now().add(const Duration(days: 3));
  DateRangePickerController controller = DateRangePickerController();
  final ValueNotifier<Map<String, dynamic>> date = ValueNotifier({
    'dateNow': DateTime.now(),
    'currentMonth': DateTime.now(),
    'type': CalendarRangeType.daily
  });

  List<DateTime> generateDateRange(DateTime start, DateTime end) {
    final dates = <DateTime>[];
    var current = DateUtils.dateOnly(start);

    final last = DateUtils.dateOnly(end);

    while (!current.isAfter(last)) {
      dates.add(current);
      current = current.add(const Duration(days: 1));
    }

    return dates;
  }

  List<DateTime> getBlackoutDates() {
    if (holidays == null) return [];

    final blackoutDates = <DateTime>[];

    final fullDayHolidays = holidays.where((h) =>
      h.timeFrom == null &&
      h.timeUntil == null &&
      h.dateFrom != null &&
      h.dateUntil != null
    );

    for (final holiday in fullDayHolidays) {
      blackoutDates.addAll(
        generateDateRange(
          holiday.dateFrom!,
          holiday.dateUntil!,
        ),
      );
    }

    return blackoutDates;
  }

  await showGeneralDialog(
    context: context,
    barrierDismissible: true,
    barrierLabel: 'Dismiss',
    barrierColor: Colors.black.withValues(alpha: 0.15), 
    transitionDuration: const Duration(milliseconds: 200),
    pageBuilder: (_, __, ___) => Center(
      child: Container(
        width: MediaQuery.of(context).size.width - 48,
        height: 441,
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(  
          color: Colors.white,
          borderRadius: BorderRadius.circular(20)
        ),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(12),
              child: Row(
                children: [
                  ValueListenableBuilder(
                    valueListenable: date,
                    builder: (_, val, __) {
                      String label;
                      final DateTime? single = val['dateNow']; // single date wajib ada

                      if (val['type'] == CalendarRangeType.daily) {
                        // Contoh: 01 Sep 2025
                        label = DateFormat('dd MMM yyyy', 'id_ID').format(single!);
                      } else if (val['type'] == CalendarRangeType.monthly) {
                        // Contoh: September 2025
                        label = DateFormat('MMMM yyyy', 'id_ID').format(single!);
                      } else {
                        // Yearly
                        // Contoh: 2025
                        label = '${single!.year}';
                      }
                      
                      return GestureDetector(
                        onTap: () {
                          if(val['type'] == CalendarRangeType.daily) {
                            date.value = {
                              ...date.value,
                              'type': CalendarRangeType.monthly
                            };
                            controller.view = DateRangePickerView.year;
                          } else if(val['type'] == CalendarRangeType.monthly) {
                            date.value = {
                              ...date.value,
                              'type': CalendarRangeType.yearly
                            };
                            controller.view = DateRangePickerView.decade;
                          }
                        },
                        child: Text(
                          label,
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                            decoration: TextDecoration.none,
                            fontFamily: 'Inter',
                          ),
                        ),
                      );
                    }
                  ),
                  const Spacer(flex: 1),
                  GestureDetector(
                    onTap: () => controller.backward!(),
                    child: Container(  
                      height: 25,
                      width: 25,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(
                          color: const Color.fromRGBO(218, 218, 218, 1),
                          width: 0.5
                        )
                      ),
                      child: const Center(  
                        child: Icon(
                          Icons.arrow_back_ios_new_rounded,
                          color: CustomColors.grey,
                          size: 12,
                        ),
                      ),
                    ),
                  ),
                  0.width24,
                  GestureDetector(
                    onTap: () => controller.forward!(),
                    child: Container(  
                      height: 25,
                      width: 25,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(
                          color: const Color.fromRGBO(218, 218, 218, 1),
                          width: 0.5
                        )
                      ),
                      child: const Center(  
                        child: Icon(
                          Icons.arrow_forward_ios_rounded,
                          color: CustomColors.grey,
                          size: 12,
                        ),
                      ),
                    ),
                  )
                ],
              ),
            ),
            ClipRRect(
              borderRadius: BorderRadiusGeometry.circular(12),
              child: ValueListenableBuilder( 
                valueListenable: date,
                builder: (_, val, child) => SfDateRangePicker(
                  controller: controller,
                  view: val['type'] == CalendarRangeType.daily
                    ? DateRangePickerView.month
                    : val['type'] == CalendarRangeType.monthly
                        ? DateRangePickerView.year
                        : DateRangePickerView.decade,
                  minDate: (isAppt) ? DateTime(
                    now.year,
                    now.month,
                    now.day,
                  ) : minimumDate != null ? DateTime(
                    minimumDate.year,
                    minimumDate.month,
                    minimumDate.day
                  ) : null,
                  maxDate: (isAppt) ? DateTime(
                    day4.year,
                    day4.month,
                    day4.day,
                  ) : null,
                  initialDisplayDate: DateTime.now(),
                  selectionMode: DateRangePickerSelectionMode.single,
                  initialSelectedDate: DateTime.now(),
                  backgroundColor: Colors.white,
                  headerStyle: const DateRangePickerHeaderStyle(
                    textAlign: TextAlign.center,
                    textStyle: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                    ),
                    backgroundColor: Colors.white
                  ),
                  showNavigationArrow: false,
                  monthViewSettings: DateRangePickerMonthViewSettings(
                    weekendDays: const [7],
                    blackoutDates: isAppt ? getBlackoutDates() :  null
                  ),
                  headerHeight: 0,
                  monthCellStyle: const DateRangePickerMonthCellStyle(
                    todayTextStyle: TextStyle(color: Colors.black),
                    textStyle: TextStyle(color: Colors.black),
                    disabledDatesTextStyle: TextStyle(color: CustomColors.lightGrey),
                    weekendTextStyle: TextStyle(color: CustomColors.primaryColor),
                  ),
                  selectionColor: CustomColors.primaryColor,
                  todayHighlightColor: CustomColors.primaryColor,
                  selectionTextStyle: const TextStyle(color: Colors.white),
                  onSelectionChanged: (DateRangePickerSelectionChangedArgs args) {
                    date.value = {
                      ...date.value,
                      'dateNow': args.value as DateTime
                    };
                  },
                  onViewChanged: (args) {
                    WidgetsBinding.instance.addPostFrameCallback((_) {
                      date.value = {
                      ...date.value,
                      'currentMonth': args.visibleDateRange.startDate!
                    };
                    });
                  },
                ),
              ),
            ),
            0.height20,
            Row(  
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(  
                  height: 35,
                  width: 100,
                  decoration: BoxDecoration(
                    border: Border.all(  
                      color: const Color.fromRGBO(218, 218, 218, 1),
                      width: 0.5
                    ),
                    borderRadius: BorderRadius.circular(8)
                  ),
                  child: Center(  
                    child: ValueListenableBuilder(
                      valueListenable: date,
                      builder: (_, value, child) => Text(  
                        DateFormat('dd/MM/yyyy').format(value['dateNow']),
                        style: const TextStyle(  
                          fontSize: 12,
                          color: Colors.black,
                          fontWeight: FontWeight.normal,
                          decoration: TextDecoration.none,
                        )
                      ),
                    )
                  ),
                ),
                ValueListenableBuilder(
                  valueListenable: date,
                  builder: (_, val, child) => Btn(  
                    height: 40,
                    width: 80,
                    colorBtn: CustomColors.primaryColor,
                    text: 'Pilih',
                    textColor: Colors.white,
                    fontSize: 12,
                    onTap: () {
                      onTap(val['dateNow']);
                  
                      if(isAppt) {
                        if(DateTime.now().add(const Duration(hours: 2)).isAfter(DateTime((val['dateNow'] as DateTime).year, (val['dateNow'] as DateTime).month, (val['dateNow'] as DateTime).day, 20, 30))) {
                          context.read<AppointmentBloc>().add(const AppointmentEvent.onTimeChange(
                            time: null
                          ));
                        } else if((val['dateNow'] as DateTime).isBefore(DateTime.now()) && (isCheckTime)) {
                          context.read<AppointmentBloc>().add(AppointmentEvent.onTimeChange(
                            time: DateTime(1, 1, 1, DateTime.now().add(const Duration(hours: 1)).hour, 0)
                          ));
                        } 
                      }
                  
                      Navigator.of(context, rootNavigator: true).pop();
                    },
                    borderRadius: BorderRadius.circular(12),
                    borderBtn: Border.all(
                      color: CustomColors.primaryColor,
                      width: 1
                    ),
                  ),
                )
              ],
            )
          ],
        ),
      ),
    ), 
  ).then((_) {
    controller.dispose();
    date.dispose();
  });
}