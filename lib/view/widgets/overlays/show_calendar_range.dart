import 'package:adminrocket/core/util.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:adminrocket/core/custom/custom_colors.dart';
import 'package:adminrocket/core/ext.dart';
import 'package:adminrocket/view/widgets/buttons/btn.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';

void showCalendarRange(BuildContext context, {
  required final void Function(Map<String, dynamic>) onTap,
  final DateTime? minimumDate,
}) async {
  DateRangePickerController controller = DateRangePickerController();
  final ValueNotifier<Map<String, dynamic>> date = ValueNotifier({
    'range': null,
    'currentMonth': DateTime.now(),
    'type': CalendarRangeType.daily
  });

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
                    builder: (_, val, __) => GestureDetector(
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
                      child: Builder(
                        builder: (_) {
                          String label;
                          final PickerDateRange? range = val['range'];
                          DateTime? start = range?.startDate;
                          DateTime? end = range?.endDate;

                          if (val['type'] == CalendarRangeType.daily) {
                            if (start != null && end != null) {
                              // Daily range → contoh: 01 Sep 2025 - 07 Sep 2025
                              label =
                                  "${DateFormat("dd MMM yyyy", "id_ID").format(start)} - ${DateFormat("dd MMM yyyy", "id_ID").format(end)}";
                            } else {
                              label = DateFormat('MMMM yyyy', 'id_ID').format(val['currentMonth']);
                            }
                          } else if (val['type'] == CalendarRangeType.monthly) {
                            if (start != null && end != null) {
                              // Monthly range → contoh: Januari 2025 - Maret 2025
                              label =
                                  "${DateFormat("MMMM", "id_ID").format(start)} - ${DateFormat("MMMM yyyy", "id_ID").format(end)}";
                            } else {
                              final year = val['currentMonth'].year;
                              label = 'Januari - Desember $year';
                            }
                          } else {
                            if (start != null && end != null) {
                              // Yearly range → contoh: 2022 - 2025
                              label = '${start.year} - ${end.year}';
                            } else {
                              // Default dekade dari currentMonth
                              final year = val['currentMonth'].year;
                              final startYear = (year ~/ 10) * 10;
                              final endYear = startYear + 9;
                              label = '$startYear - $endYear';
                            }
                          }

                          return Text(
                            label,
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                              color: Colors.black,
                              decoration: TextDecoration.none,
                              fontFamily: 'Inter',
                            ),
                          );
                        },
                      ),
                    ),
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
                  0.width12,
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
                  allowViewNavigation: val['type'] == CalendarRangeType.daily
                    ? true
                    : false,
                  minDate: minimumDate != null ? DateTime(
                    minimumDate.year,
                    minimumDate.month,
                    minimumDate.day
                  ) : null,
                  maxDate: null,
                  view: val['type'] == CalendarRangeType.daily
                    ? DateRangePickerView.month
                    : val['type'] == CalendarRangeType.monthly
                        ? DateRangePickerView.year
                        : DateRangePickerView.decade,
                  initialDisplayDate: DateTime.now(),
                  selectionMode: DateRangePickerSelectionMode.range,
                  initialSelectedDate: DateTime.now(),
                  backgroundColor: Colors.white,
                  headerStyle: const DateRangePickerHeaderStyle(
                    textAlign: TextAlign.left,
                    textStyle: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                    ),
                    backgroundColor: Colors.white
                  ),
                  showNavigationArrow: true,
                  monthViewSettings: const DateRangePickerMonthViewSettings(
                    weekendDays: [7],
                    blackoutDates: null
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
                  onSelectionChanged: (args) {
                    if (args.value is PickerDateRange) {
                      DateTime? start = args.value.startDate;
                      DateTime? end = args.value.endDate;
                
                      if (start != null && end != null) {
                        if (val['type'] == CalendarRangeType.monthly) {
                          start = DateTime(start.year, start.month, 1);
                          end = DateTime(end.year, end.month + 1, 0);
                        } else if (val['type'] == CalendarRangeType.yearly) {
                          start = DateTime(start.year, 1, 1);
                          end = DateTime(end.year, 12, 31);
                        }
                        // Update range value
                        date.value = {
                          ...date.value,
                          'range': PickerDateRange(start, end)
                        };
                      }
                    }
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
                  width: 180,
                  decoration: BoxDecoration(
                    border: Border.all(
                        color: const Color.fromRGBO(218, 218, 218, 1),
                        width: 0.5),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Center(
                    child: ValueListenableBuilder(
                      valueListenable: date,
                      builder: (_, val, __) {
                        if (val['range'] == null ||
                            val['range'].startDate == null ||
                            val['range'].endDate == null) {
                          return const Text(
                            'Belum dipilih',
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.black,
                              fontWeight: FontWeight.normal,
                              fontFamily: 'Inter',
                              decoration: TextDecoration.none
                            ),
                          );
                        }
                        return Text(
                          "${DateFormat('dd/MM/yyyy').format(val['range'].startDate!)} - "
                          "${DateFormat('dd/MM/yyyy').format(val['range'].endDate!)}",
                          style: const TextStyle(
                            fontSize: 12,
                            color: Colors.black,
                            fontWeight: FontWeight.normal,
                            fontFamily: 'Inter',
                            decoration: TextDecoration.none
                          ),
                        );
                      },
                    ),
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
                      if (val['range'] != null) {
                        onTap({
                          'range': val['range'],
                          'type': val['type'] == CalendarRangeType.daily 
                          ? 0 : val['type'] == CalendarRangeType.monthly ? 1 : 2
                        });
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