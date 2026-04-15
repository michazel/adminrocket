import 'package:adminrocket/core/app_route/app_route.gr.dart';
import 'package:adminrocket/core/custom/custom_colors.dart';
import 'package:adminrocket/core/ext.dart';
import 'package:adminrocket/core/role_manager.dart';
import 'package:adminrocket/core/util.dart';
import 'package:adminrocket/model/holiday/holiday.dart';
import 'package:adminrocket/model/schedule/schedule.dart';
import 'package:adminrocket/view/blocs/setting/setting_bloc.dart';
import 'package:adminrocket/view/widgets/buttons/btn3_footer.dart';
import 'package:adminrocket/view/widgets/containers/container_holiday.dart';
import 'package:adminrocket/view/widgets/containers/container_holiday_time.dart';
import 'package:adminrocket/view/widgets/content/content_edit_schedule.dart';
import 'package:adminrocket/view/widgets/overlays/show_confirmation.dart';
import 'package:adminrocket/view/widgets/overlays/show_success.dart';
import 'package:auto_route/auto_route.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

@RoutePage()
class ScheduleShopPage extends StatelessWidget {
  const ScheduleShopPage({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return BlocListener<SettingBloc, SettingState>(
      listener: (_, state) {
        switch (state.status) {
          case StatusNow.successDelete:
            showSuccess(context, content: state.message);
            
            context.read<SettingBloc>().add(const SettingEvent.onResetHolidayIds());
            context.read<SettingBloc>().add(const SettingEvent.onResetStatus());
          case StatusNow.successEdit:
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
                      Container(  
                        width: MediaQuery.of(context).size.width - 24,
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: CustomColors.semiWhite,
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                            color: const Color.fromRGBO(243, 243, 243, 1),
                            width: 1
                          )
                        ),
                        child: Column(  
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(  
                              'Jadwal Harian',
                              style: TextStyle(  
                                fontSize: 16,
                                fontWeight: FontWeight.bold
                              )
                            ),
                            0.height4,
                            const Text(  
                              'Atur jam buka dan tutup layanan untuk setiap hari',
                              style: TextStyle(  
                                fontSize: 12,
                                fontWeight: FontWeight.normal
                              )
                            ),
                            0.height24,
                            BlocSelector<SettingBloc, SettingState, List<Schedule>>(
                              selector: (state) => state.schedules,
                              builder: (_, schedules) {
                                const order = [
                                  'Senin',
                                  'Selasa',
                                  'Rabu',
                                  'Kamis',
                                  'Jumat',
                                  'Sabtu',
                                  'Minggu',
                                ];
                                final sortedSchedules = [...schedules]
                                  ..sort((a, b) => order.indexOf(a.day!).compareTo(order.indexOf(b.day!)));
              
                                return Column(
                                  children: sortedSchedules.map((schedule) {
                                    final day = schedule.day;
                                    final start = schedule.startTime;
                                    final end = schedule.closeTime;
              
                                    return ContentEditSchedule(
                                      readOnly: RoleManager().isAdmin(),
                                      day: day!,
                                      start: start!,
                                      end: end!,
                                      onTap: (newStart, newClose) {
                                        final updated = schedules.map((s) {
                                          if (s.day == schedule.day) {
                                            return s.copyWith(
                                              startTime: newStart,
                                              closeTime: newClose,
                                            );
                                          }
                                          return s;
                                        }).toList();
                                
                                        context.read<SettingBloc>().add(SettingEvent.onSaveSchedules(
                                          schedules: updated
                                        ));
                                      },
                                    );
                                  }).toList(),
                                );
                              }
                            )
                          ],
                        ),
                      ),
                      0.height20,
                      const Text(  
                        'Perubahan jam operasional',
                        style: TextStyle(  
                          fontSize: 16,
                          color: Colors.black,
                          fontWeight: FontWeight.bold
                        )
                      ),
                      0.height16,
                      BlocSelector<SettingBloc, SettingState, Set<String>>(
                        selector: (state) => state.holidayIds,
                        builder: (_, holidayIds) {
                          final isSelectionMode = holidayIds.isNotEmpty;
                          
                          return BlocSelector<SettingBloc, SettingState, List<Holiday>>(
                            selector: (state) => state.holidays,
                            builder: (_, holidays) => Column(  
                              children: [
                                ...holidays.map((holiday) {
                                  final id = holiday.id!;
              
                                  if(holiday.timeFrom == null || holiday.timeUntil == null) {
                                    return const SizedBox.shrink();
                                  }
              
                                  return ContainerHolidayTime(
                                    id: id,
                                    readOnly: RoleManager().isAdmin(),
                                    title: holiday.title!,
                                    dateFrom: holiday.dateFrom!,
                                    dateUntil: holiday.dateUntil!,
                                    timeFrom: holiday.timeFrom!,
                                    timeUntil: holiday.timeUntil!,
                                    desc: holiday.desc!,
                                    holidayIds: holidayIds,
                                    isSelectionMode: isSelectionMode,
                                    onLongPress: () {
                                      context.read<SettingBloc>().add(SettingEvent.onHolidayIdsChange(id: id));
                                    },
                                    onTap: () {
                                      if (isSelectionMode) {
                                        context.read<SettingBloc>().add(SettingEvent.onHolidayIdsChange(id: id));
                                      } 
                                    },
                                    onTapEdit: () {
                                      context.pushRoute(MgtHolidayTimeRoute(
                                        holiday: holiday
                                      ));
                                    },
                                  );
                                }),
                                if(RoleManager().isOwner()) GestureDetector(
                                  onTap: () {
                                    context.pushRoute(MgtHolidayTimeRoute(isAdd: true));
                                  },
                                  child: DottedBorder(
                                    options: const RoundedRectDottedBorderOptions(
                                      strokeWidth: 2,
                                      dashPattern: [3, 6],
                                      color: CustomColors.primaryColor,
                                      radius: Radius.circular(8),
                                    ),
                                    child: Container(  
                                      height: 110,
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
                                            'Tambah Jadwal Liburan',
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
                                0.height20
                              ],
                            ),
                          );
                        } 
                      ),
                      0.height20,
                      const Text(  
                        'Jadwal Libur',
                        style: TextStyle(  
                          fontSize: 16,
                          color: Colors.black,
                          fontWeight: FontWeight.bold
                        )
                      ),
                      0.height16,
                      BlocSelector<SettingBloc, SettingState, Set<String>>(
                        selector: (state) => state.holidayIds,
                        builder: (_, holidayIds) {
                          final isSelectionMode = holidayIds.isNotEmpty;
                          
                          return BlocSelector<SettingBloc, SettingState, List<Holiday>>(
                            selector: (state) => state.holidays,
                            builder: (_, holidays) => Column(  
                              children: [
                                ...holidays.map((holiday) {
                                  final id = holiday.id!;
              
                                  if(holiday.timeFrom != null || holiday.timeUntil != null) {
                                    return const SizedBox.shrink();
                                  }
                                    
                                  return ContainerHoliday(  
                                    id: id,
                                    readOnly: RoleManager().isAdmin(),
                                    title: holiday.title!,
                                    dateFrom: holiday.dateFrom!,
                                    dateUntil: holiday.dateUntil!,
                                    desc: holiday.desc!,
                                    holidayIds: holidayIds,
                                    isSelectionMode: isSelectionMode,
                                    onLongPress: () {
                                      context.read<SettingBloc>().add(SettingEvent.onHolidayIdsChange(id: id));
                                    },
                                    onTap: () {
                                      if (isSelectionMode) {
                                        context.read<SettingBloc>().add(SettingEvent.onHolidayIdsChange(id: id));
                                      } 
                                    },
                                    onTapEdit: () {
                                      context.pushRoute(MgtHolidayRoute(
                                        holiday: holiday
                                      ));
                                    },
                                  );
                                }),
                                if(RoleManager().isOwner())GestureDetector(
                                  onTap: () {
                                    context.pushRoute(MgtHolidayRoute(isAdd: true));
                                  },
                                  child: DottedBorder(
                                    options: const RoundedRectDottedBorderOptions(
                                      strokeWidth: 2,
                                      dashPattern: [3, 6],
                                      color: CustomColors.primaryColor,
                                      radius: Radius.circular(8),
                                    ),
                                    child: Container(  
                                      height: 110,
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
                                            'Tambah Jadwal Liburan',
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
                                if(RoleManager().isAdmin()) const SizedBox(height: 16),
                                isSelectionMode && RoleManager().isOwner()
                                ? const SizedBox(height: 157 + 12) 
                                : const SizedBox(height: 90 + 12)
                              ],
                            ),
                          );
                        } 
                      ),
                    ],
                  ),
                ),
              ),
            ),
            if(RoleManager().isOwner()) BlocSelector<SettingBloc, SettingState, StatusNow>(
              selector: (state) => state.status,
              builder: (_, status) => BlocSelector<SettingBloc, SettingState, Set<String>>(
                selector: (state) => state.holidayIds,
                builder: (_, holidayIds) => Btn3Footer(  
                  condition: holidayIds.isNotEmpty,
                  selectedIds: holidayIds,
                  text1: 'Hapus',
                  text2: 'Kembali',
                  text3: 'Simpan',
                  textColor1: holidayIds.isEmpty 
                  ? const Color.fromRGBO(157, 157, 157, 1)
                  : Colors.white,
                  textColor2: CustomColors.primaryColor,
                  textColor3: Colors.white,
                  backgroundColor1: holidayIds.isEmpty 
                  ? const Color.fromRGBO(240, 240, 240, 1)
                  : CustomColors.primaryColor,
                  backgroundColor2: Colors.white,
                  backgroundColor3: CustomColors.primaryColor,
                  borderColor2: CustomColors.primaryColor,
                  onTap1: holidayIds.isEmpty ? 
                  () {} : () {
                    showConfirmation(
                      context, 
                      title: 'Apakah yakin ingin menghapus jadwal liburan?', 
                      content: 'jadwal liburan akan dihapus secara permanen dan tidak dapat kembali', 
                      onYes: () {
                        context.read<SettingBloc>().add(const SettingEvent.onDeleteHoliday());
                      }
                    ); 
                  },
                  onTap2: () {
                    context.read<SettingBloc>().add(const SettingEvent.onResetHolidayIds());
                  },
                  onTap3: status != StatusNow.loading ? () {
                    context.read<SettingBloc>().add(const SettingEvent.onEditSchedules());
                  } : null,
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
        ),
      ),
    );
  }
}