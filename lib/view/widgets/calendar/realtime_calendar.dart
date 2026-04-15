import 'package:adminrocket/model/appt/appt.dart';
import 'package:adminrocket/model/area/area.dart';
import 'package:adminrocket/view/widgets/calendar/calendar_fusion.dart';
import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_calendar/calendar.dart';

class RealtimeCalendar extends CalendarDataSource {
  RealtimeCalendar(List<Appt> appts, List<Area> areas) {
    // Mapping Appt → List<Appointment>
    List<Appointment> allAppointments = [];

    DateTime parseSlotKey(String slotKey) {
      final parts = slotKey.split('-'); // areaId-yyyyMMdd-HHmm
      final datePart = parts[1];
      final timePart = parts[2];
      return DateTime(
        int.parse(datePart.substring(0, 4)),
        int.parse(datePart.substring(4, 6)),
        int.parse(datePart.substring(6, 8)),
        int.parse(timePart.substring(0, 2)),
        int.parse(timePart.substring(2, 4)),
      );
    }

    for (final appt in appts) {
      // if (appt.statusPayment != 'settlement') continue;
      final slotKeys = appt.slotKeys ?? [];
      if (slotKeys.isEmpty || appt.statusAppt == 'Gagal') continue;

      // Kelompokkan slot berdasarkan areaId
      Map<String, List<String>> slotsByArea = {};
      for (final key in slotKeys) {
        final areaId = key.split('-').first;
        slotsByArea.putIfAbsent(areaId, () => []).add(key);
      }

      for (final entry in slotsByArea.entries) {
        final areaId = entry.key;
        final keys = entry.value;
        if (keys.isEmpty) continue;

        // Urutkan slot berdasarkan waktu
        keys.sort((a, b) => parseSlotKey(a).compareTo(parseSlotKey(b)));

        final startTime = parseSlotKey(keys.first);
        final endTime = parseSlotKey(keys.last);
        final durationMinutes = (keys.length - 1) * 30;

        final appointment = Appointment(
          startTime: startTime,
          endTime: endTime,
          subject: appt.services?.map((s) => s.name).join(', ') ?? '-',
          color: const Color.fromRGBO(251, 188, 5, 1),
          resourceIds: [areaId],
          notes: '$durationMinutes Menit',
          id: appt,
        );

        allAppointments.add(appointment);
      }
    }

    appointments = allAppointments;
    resources = buildResources(areas);
  }
}
