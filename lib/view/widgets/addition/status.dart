import 'package:flutter/material.dart';
import 'package:adminrocket/core/custom/custom_colors.dart';
import 'package:adminrocket/core/ext.dart';
import 'package:adminrocket/model/holiday/holiday.dart';
import 'package:adminrocket/model/schedule/schedule.dart';

class Status extends StatefulWidget {
  final List<Holiday> holidays;
  final List<Schedule> schedules;
  final DateTime? selectedDate;

  const Status({
    super.key,
    required this.holidays,
    required this.schedules,
    this.selectedDate,
  });

  @override
  State<Status> createState() => _StatusState();
}

class _StatusState extends State<Status>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  bool isOpen = true;
  bool isHoliday = false;

  @override
  void initState() {
    super.initState();
    _checkStatus();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 1),
    )..repeat(reverse: true);

    _animation = Tween<double>(begin: 6, end: 12).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void didUpdateWidget(covariant Status oldWidget) {
    super.didUpdateWidget(oldWidget);
    _checkStatus();
    setState(() {});
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  // ================= CORE LOGIC =================

  void _checkStatus() {
    final now = widget.selectedDate ?? DateTime.now();

    // 1️⃣ Cek holiday dulu (PRIORITAS TERTINGGI)
    isHoliday = _isHolidayNow(now);
    if (isHoliday) {
      isOpen = false;
      return;
    }

    final today = DateTime.now();
    final isToday = DateUtils.isSameDay(now, today);

    // 2️⃣ Bukan hari ini & bukan holiday → buka
    if (!isToday) {
      isOpen = true;
      return;
    }

    // 3️⃣ Hari ini & bukan holiday → cek schedule
    isOpen = _isOpenBySchedule(now);
  }

  bool _isHolidayNow(DateTime now) {
    final today = DateUtils.dateOnly(now);

    return widget.holidays.any((holiday) {
      if (holiday.dateFrom == null || holiday.dateUntil == null) return false;

      final startDate = DateUtils.dateOnly(holiday.dateFrom!);
      final endDate   = DateUtils.dateOnly(holiday.dateUntil!);

      final inDateRange =
          (today.isAtSameMomentAs(startDate) || today.isAfter(startDate)) &&
          (today.isAtSameMomentAs(endDate)   || today.isBefore(endDate));

      if (!inDateRange) return false;

      // FULL DAY HOLIDAY
      if (holiday.timeFrom == null || holiday.timeUntil == null) {
        return true;
      }

      // TIME BASED HOLIDAY
      final startTime = DateTime(
        today.year,
        today.month,
        today.day,
        holiday.timeFrom!.hour,
        holiday.timeFrom!.minute,
      );

      final endTime = DateTime(
        today.year,
        today.month,
        today.day,
        holiday.timeUntil!.hour,
        holiday.timeUntil!.minute,
      );

      return now.isAfter(startTime) && now.isBefore(endTime);
    });
  }

  bool _isOpenBySchedule(DateTime now) {
    final todayName = _dayName(now.weekday);

    final todaySchedule = widget.schedules
        .where((s) => s.day == todayName)
        .toList();

    if (todaySchedule.isEmpty) return false;

    final schedule = todaySchedule.first;

    if (schedule.startTime == null || schedule.closeTime == null) {
      return false;
    }

    final start = _parseTime(now, schedule.startTime!);
    final end   = _parseTime(now, schedule.closeTime!);

    return now.isAfter(start) && now.isBefore(end);
  }

  // ================= HELPERS =================

  DateTime _parseTime(DateTime date, String time) {
    final parts = time.split(':');
    return DateTime(
      date.year,
      date.month,
      date.day,
      int.parse(parts[0]),
      int.parse(parts[1]),
    );
  }

  String _dayName(int weekday) {
    const days = [
      'Senin',
      'Selasa',
      'Rabu',
      'Kamis',
      'Jumat',
      'Sabtu',
      'Minggu',
    ];
    return days[weekday - 1];
  }

  // ================= UI =================

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          height: 18,
          width: 18,
          decoration: BoxDecoration(
            color: isOpen
                ? CustomColors.green.withValues(alpha: 0.3)
                : CustomColors.primaryColor.withValues(alpha: 0.3),
            shape: BoxShape.circle,
          ),
          child: Center(
            child: AnimatedBuilder(
              animation: _animation,
              builder: (_, __) {
                return Container(
                  height: _animation.value,
                  width: _animation.value,
                  decoration: BoxDecoration(
                    color: isOpen
                        ? CustomColors.green
                        : CustomColors.primaryColor,
                    shape: BoxShape.circle,
                  ),
                );
              },
            ),
          ),
        ),
        4.width4,
        Text(
          isOpen ? 'Buka' : 'Tutup',
          style: TextStyle(
            color:
                isOpen ? CustomColors.green : CustomColors.primaryColor,
            fontSize: 12,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}
