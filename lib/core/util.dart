import 'dart:ui' as ui;

import 'package:adminrocket/core/auth/token_manager.dart';
import 'package:adminrocket/core/ext.dart';
import 'package:adminrocket/core/hive_key.dart';
import 'package:adminrocket/core/injection/injection.dart';
import 'package:adminrocket/model/appt/appt.dart';
import 'package:adminrocket/model/area/area.dart';
import 'package:adminrocket/model/car/car.dart';
import 'package:adminrocket/model/category_service/category_service.dart';
import 'package:adminrocket/model/holiday/holiday.dart';
import 'package:adminrocket/model/local_notification/local_notification.dart';
import 'package:adminrocket/model/local_notification/local_notification_hive.dart';
import 'package:adminrocket/model/schedule/schedule.dart';
import 'package:adminrocket/model/service/service.dart';
import 'package:adminrocket/model/shop/shop.dart';
import 'package:adminrocket/model/stock/stock.dart';
import 'package:adminrocket/model/user/user.dart';
import 'package:adminrocket/view/pages/home/transaction/transaction_share.dart';
import 'package:adminrocket/view/widgets/overlays/show_alert.dart';
import 'package:adminrocket/view/widgets/overlays/show_success.dart';
import 'package:async/async.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:esc_pos_utils/esc_pos_utils.dart';
import 'package:firebase_auth/firebase_auth.dart' as fb;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:intl/intl.dart';
import 'package:jwt_decoder/jwt_decoder.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:print_bluetooth_thermal/print_bluetooth_thermal.dart';
import 'package:screenshot/screenshot.dart';
import 'package:share_plus/share_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';

enum StatusNow {
  initial, 
  loading, 
  successLoad, 
  successCreate, 
  successEdit, 
  successDelete, 
  failure
}

enum CalendarRangeType { daily, monthly, yearly }

String getInitials(String text, {bool upper = true}) {
  final words = text.trim().split(RegExp(r'\s+')).where((w) => w.isNotEmpty).toList();

  if (words.isEmpty) return '';

  String initials;
  if (words.length == 1) {
    initials = words.first.characters.first;
  } else if (words.length == 2) {
    initials = words.map((w) => w.characters.first).join();
  } else {
    initials = words.first.characters.first + words.last.characters.first;
  }

  return upper ? initials.toUpperCase() : initials;
}

bool isValidUser(User? user) {
  if (user == null) return false;

  return user.name!.trim().isNotEmpty &&
    user.phone!.trim().isNotEmpty;
}

bool isValidShop(Shop? shop) {
  if (shop == null) return false;

  return shop.address!.trim().isNotEmpty &&
    shop.email!.trim().isNotEmpty &&
    shop.phone!.trim().isNotEmpty;
}

bool isValidHoliday(Holiday? holiday) {
  if (holiday == null) return false;

  return holiday.title!.trim().isNotEmpty &&
    holiday.desc!.trim().isNotEmpty &&
    holiday.dateFrom != null &&
    holiday.dateUntil != null;
}

bool isValidCategory(CategoryService? category) {
  if (category == null) return false;

  return category.category!.trim().isNotEmpty &&
    category.choose!.trim().isNotEmpty &&
    category.isMandatory != null;
}

bool isValidService(Service? service) {
  if (service == null) return false;

  return service.name!.trim().isNotEmpty &&
    service.duration != null && service.point != null && service.isRedeem != null &&
    service.isCompliment != null && service.price != null && service.price!['small'] != 0 && 
    service.price!['medium'] != 0 && service.price!['large'] != 0;
}

bool isValidArea(Area? area, Set<String> categoryIds) {
  if (area == null) return false;

  return area.name!.trim().isNotEmpty &&
    area.desc!.trim().isNotEmpty &&
    categoryIds.isNotEmpty;
}

bool isValidAddStock(Stock? stock) {
  if (stock == null) return false;

  return stock.name != null && stock.name!.trim().isNotEmpty &&
    stock.price != null && stock.qty != null &&
    stock.type != null && stock.type!.trim().isNotEmpty &&
    stock.unit != null && stock.unit!.trim().isNotEmpty;
}

bool isValidEditStock(Stock? stock) {
  if (stock == null) return false;

  return stock.name != null && stock.name!.trim().isNotEmpty &&
    stock.type != null && stock.type!.trim().isNotEmpty &&
    stock.unit != null && stock.unit!.trim().isNotEmpty;
}

bool canSelectArea(
  Area area,
  List<CategoryService> categories,
) {
  final allowed = area.allowedCategories ?? [];

  // cari kategori mandatory
  final mandatoryCategories = categories.where((c) => c.isMandatory == true);

  // cek apakah salah satu mandatory ada di allowedCategories area ini
  return mandatoryCategories.any((c) => allowed.contains(c.id));
}

bool isValidCar(Car? car) {
  if (car == null) return false;

  return car.brand!.trim().isNotEmpty &&
    car.plate!.trim().isNotEmpty &&
    car.color!.trim().isNotEmpty &&
    car.size!.trim().isNotEmpty;
}

bool isValidAppt(Appt? appt) {
  if (appt == null) return false;

  return appt.branchId != null && appt.branchId!.trim().isNotEmpty &&
    appt.user != null && appt.user!.id!.trim().isNotEmpty &&
    appt.slotKeys != null && appt.slotKeys!.isNotEmpty &&
    appt.car != null && isValidCar(appt.car) &&
    appt.services != null && appt.services!.isNotEmpty;
}

bool isWithinOperationalHours(
  DateTime dt,
  Map<int, Map<String, int>> schedulesByDay,
) {
  final daySchedule = schedulesByDay[dt.weekday];

  // ❌ Tidak ada jadwal hari ini → TUTUP
  if (daySchedule == null) return false;

  final startHour = daySchedule['start']!;
  final endHour = daySchedule['end']!;

  final currentMinutes = dt.hour * 60 + dt.minute;
  final startMinutes = startHour * 60;
  final endMinutes = endHour * 60;

  // ✔ start <= waktu < end
  return currentMinutes >= startMinutes &&
      currentMinutes < endMinutes;
}


List<String> buildSlotKeys({ 
  required DateTime start,
  required List<Service> services,
  required List<Area> areas,
  required List<CategoryService> categories,
  required Set<String> blockedSlotKeys,
  required Map<int, Map<String, int>> schedulesByDay,
}) {
  final keys = <String>[];
  var current = start;

  // 🔑 simpan slot terakhir per area
  final Map<String, DateTime> lastSlotPerArea = {};

  String? lastUsedAreaId;

  for (final service in services) {
    final dur = service.duration ?? 0;
    var minutesPassed = 0;

    final matchedAreas = areas.where((a) =>
        (a.allowedCategories ?? []).contains(service.categoryId)).toList();

    if (matchedAreas.isEmpty) return [];

    while (minutesPassed < dur) {
      // ❌ di luar jam operasional
      if (!isWithinOperationalHours(current, schedulesByDay)) {
        return [];
      }

      bool slotPicked = false;

      // 🔁 prioritas area terakhir
      final orderedAreas = [
        if (lastUsedAreaId != null)
          ...matchedAreas.where((a) => a.id == lastUsedAreaId),
        ...matchedAreas.where((a) => a.id != lastUsedAreaId),
      ];

      for (final area in orderedAreas) {
        final slotKey =
            "${area.id}-${DateFormat("yyyyMMdd-HHmm").format(current)}";

        if (!blockedSlotKeys.contains(slotKey)) {
          keys.add(slotKey);

          lastUsedAreaId = area.id;
          lastSlotPerArea[area.id!] = current;

          minutesPassed += 30;
          slotPicked = true;
          break; // ⛔ hanya satu area
        }
      }

      // ❗ slot HARUS kontigu
      current = current.add(const Duration(minutes: 30));

      if (!slotPicked) continue;
    }
  }

  // 🟢 slot penutup (+30 menit) UNTUK SEMUA AREA YANG DIPAKAI
  for (final entry in lastSlotPerArea.entries) {
    final areaId = entry.key;
    final lastTime = entry.value;
    final closingTime = lastTime.add(const Duration(minutes: 30));

    if (!isWithinOperationalHours(closingTime, schedulesByDay)) {
      return [];
    }

    final closingKey =
        "$areaId-${DateFormat("yyyyMMdd-HHmm").format(closingTime)}";

    if (!blockedSlotKeys.contains(closingKey)) {
      keys.add(closingKey);
    }
  }

  return keys;
}


DateTime parseSlotDateTime(String slotKey) {
  final parts = slotKey.split('-');
  final date = parts[1]; // yyyyMMdd
  final time = parts[2]; // HHmm

  return DateTime(
    int.parse(date.substring(0, 4)),
    int.parse(date.substring(4, 6)),
    int.parse(date.substring(6, 8)),
    int.parse(time.substring(0, 2)),
    int.parse(time.substring(2, 4)),
  );
}

Set<String> getBlockedSlotKeys(List<Appt> appts) {
  final now = DateTime.now();
  final limit = now.add(const Duration(days: 3));

  // areaId|date -> List<(slotKey, DateTime)>
  final Map<String, List<MapEntry<String, DateTime>>> grouped = {};

  for (final appt in appts) {
    for (final key in appt.slotKeys ?? []) {
      final dt = parseSlotDateTime(key);
      if (dt.isBefore(now) || dt.isAfter(limit)) continue;

      final parts = key.split('-');
      final areaId = parts.first;
      final date = parts[1];

      final groupKey = '$areaId|$date';
      grouped.putIfAbsent(groupKey, () => []);
      grouped[groupKey]!.add(MapEntry(key, dt));
    }
  }

  final blocked = <String>{};

  for (final entries in grouped.values) {
    entries.sort((a, b) => a.value.compareTo(b.value));

    for (int i = 0; i < entries.length - 1; i++) {
      final current = entries[i];
      final next = entries[i + 1];

      final diff = next.value.difference(current.value);

      // 🔑 hanya blok jika BENAR-BENAR berurutan (30 menit)
      if (diff == const Duration(minutes: 30)) {
        blocked.add(current.key);
      }
    }
  }

  return blocked;
}

String parseTime(String slotKey) {
  final parts = slotKey.split('-'); 
  final timePart = parts[2]; 
  final hour = int.parse(timePart.substring(0, 2));
  final minute = int.parse(timePart.substring(2, 4));

  final dt = DateTime(0, 1, 1, hour, minute);
  return DateFormat('HH:mm').format(dt);
}

String buildTimeRange(List<String> slotKeys) {
  if (slotKeys.isEmpty) return '';

  final start = parseTime(slotKeys.first);
  final end = parseTime(slotKeys.last);

  return '$start - $end';
}

int calculateTotalPrice({
  required Service? service,
  required List<Service> services,
  required String? carSize,
}) {
  int totalPrice = 0;

  for (final serviceInList in services) {
    final priceForSize = serviceInList.price?[carSize?.toLowerCase()] ?? 0;

    if (serviceInList.isRedeem == true && serviceInList == service) {
      continue;
    }

    totalPrice += priceForSize;
  }

  return totalPrice;
}

List<Area> getMatchedAreas(
  {
    required List<Service> selectedServices, 
    required List<CategoryService> categories, 
    required List<Area> areas
  }) {
  final nonMandatoryCategoryIds = categories
      .where((c) => c.isMandatory != true)
      .map((c) => c.id)
      .whereType<String>()
      .toSet();

  final selectedCategoryIds = selectedServices
      .map((s) => s.categoryId)
      .whereType<String>()
      .toSet();

  final matchedAreas = areas.where((area) {
    final allowed = area.allowedCategories ?? [];
    return allowed.any((catId) =>
        nonMandatoryCategoryIds.contains(catId) &&
        selectedCategoryIds.contains(catId));
  }).toList();

  return matchedAreas;
}

bool isSameDay(DateTime a, DateTime b) {
  return a.year == b.year && a.month == b.month && a.day == b.day;
}

DateTime? parseSlotKeyDate(String slotKey) {
  final parts = slotKey.split('-');
  if (parts.length < 2) return null;

  final dateStr = parts[1]; // contoh "20250920"
  if (dateStr.length != 8) return null;

  return DateTime(
    int.parse(dateStr.substring(0, 4)),
    int.parse(dateStr.substring(4, 6)),
    int.parse(dateStr.substring(6, 8)),
  );
}

List<Appt> filterAppts({
  required List<Appt> appts,

  // OPTIONAL
  String? userId,
  dynamic statusAppt,
  String? statusPayment,
  List<String>? selectedServices,
  DateTime? start,
  DateTime? end,
  String? searchName,
  bool onlyToday = false,
}) {
  return appts.where((a) {
    // --- Ambil tanggal ---
    final date = (a.slotKeys != null && a.slotKeys!.isNotEmpty)
        ? parseSlotKeyDate(a.slotKeys!.first)
        : null;

    // --- Filter userId ---
    if (userId != null && a.user?.id != userId) {
      return false;
    }

    // ============================================================
    // 🔥 FILTER STATUS — tetap support lama & baru
    // ============================================================

    if (statusAppt != null) {
      // Mode lama → String
      if (statusAppt is String) {
        if (statusAppt.isNotEmpty && statusAppt != 'Semua') {
          if (a.statusAppt != statusAppt) return false;
        }
      }

      // Mode baru → List<String>
      else if (statusAppt is List<String>) {
        // jika [], [''], atau ['Semua'] → ambil semua
        final cleaned = statusAppt.where((s) => s.trim().isNotEmpty).toList();

        if (cleaned.isNotEmpty) {
          // Hanya filter jika ada status valid
          if (!cleaned.contains(a.statusAppt)) return false;
        }
      }
    }

    if (statusPayment != null && statusPayment != 'Semua') {
      if (a.statusPayment != statusPayment) return false;
    }

    // --- Filter service ---
    if (selectedServices != null && selectedServices.isNotEmpty) {
      final match = a.services?.any(
        (service) => selectedServices.contains(service.name),
      ) ?? false;

      if (!match) return false;
    }

    // --- Filter date range ---
    if (start != null && end != null && date != null) {
      final inRange =
          date.isAfter(start.subtract(const Duration(seconds: 1))) &&
          date.isBefore(end.add(const Duration(seconds: 1)));

      if (!inRange) return false;
    }

    // --- Filter hari ini ---
    if (onlyToday && date != null) {
      if (!date.isSameDate(DateTime.now())) return false;
    }

    // --- Filter nama ---
    if (searchName != null && searchName.isNotEmpty) {
      if (!(a.user?.name?.toLowerCase().contains(searchName.toLowerCase()) ?? false)) {
        return false;
      }
    }

    return true;
  }).toList();
}

Future<String?> isLoggedIn() async {
  final tokenManager = getIt<TokenManager>();
  final user = fb.FirebaseAuth.instance.currentUser;

  if (user == null) return null;

  final validAccessToken = await tokenManager.getValidAccessToken();

  if (validAccessToken == null) return null;

  return validAccessToken;
}

Future<List<String>> getUserRoles() async {
  try {
    final token = await storage.read(key: 'access_token');
    if (token == null) return [];

    final decoded = JwtDecoder.decode(token);
    final roles = List<String>.from(decoded['realm_access']?['roles'] ?? []);

    return roles;
  } catch (_) {
    return [];
  }
}

bool isSlotKeysOverLimit({
  required List<String> slotKeys,
  required DateTime bookingDate,
}) {
  final bookingDateOnly = DateUtils.dateOnly(bookingDate);

  for (final key in slotKeys) {
    // format: areaId-YYYYMMDD-HHmm
    final parts = key.split('-');
    if (parts.length < 3) continue;

    final dateStr = parts[1]; // YYYYMMDD

    final year  = int.parse(dateStr.substring(0, 4));
    final month = int.parse(dateStr.substring(4, 6));
    final day   = int.parse(dateStr.substring(6, 8));

    final slotDate = DateTime(year, month, day);

    // ❌ slot nyebrang hari
    if (!DateUtils.isSameDay(slotDate, bookingDateOnly)) {
      return true;
    }
  }

  return false;
}

Map<String, int> weekdayMap = {
  'Senin': DateTime.monday,
  'Selasa': DateTime.tuesday,
  'Rabu': DateTime.wednesday,
  'Kamis': DateTime.thursday,
  'Jumat': DateTime.friday,
  'Sabtu': DateTime.saturday,
  'Minggu': DateTime.sunday,
};

Map<int, Map<String, int>> convertSchedules(List<Schedule> schedules) {
  final result = <int, Map<String, int>>{};

  for (final s in schedules) {
    final weekday = weekdayMap[s.day];
    if (weekday != null) {
      final startParts = s.startTime!.split(':').map(int.parse).toList();
      final endParts = s.closeTime!.split(':').map(int.parse).toList();

      result[weekday] = {
        'start': startParts[0],
        'end': endParts[0],
      };
    }
  }

  return result;
}

bool isWithinRangeInclusive(DateTime d, DateTime start, DateTime end) {
  return (d.isAtSameMomentAs(start) || d.isAfter(start)) &&
         (d.isAtSameMomentAs(end)   || d.isBefore(end));
}

// Filter appointments/expenses berdasarkan type dan range tanggal
List<T> filterItems<T>({
  required List<T> items,
  required DateTime? Function(T item) getDate,
  DateTime? start,
  DateTime? end,
  bool Function(T item)? where,
}) {
  if (start == null || end == null) return [];

  final startOnly = DateUtils.dateOnly(start);
  final endOnly   = DateUtils.dateOnly(end);

  return items.where((item) {
    final date = getDate(item);
    if (date == null) return false;

    final created = DateUtils.dateOnly(date);
    final inRange = (created.isAtSameMomentAs(startOnly) || created.isAfter(startOnly)) &&
                    (created.isAtSameMomentAs(endOnly)   || created.isBefore(endOnly));

    if (!inRange) return false;

    return where?.call(item) ?? true;
  }).toList();
}

// Buat title recap
String buildTitle({
  required int mode,
  required DateTime? start,
  required DateTime? end,
  required int count,
}) {
  if (mode == 0) {
    // Harian
    if (DateUtils.isSameDay(start, end)) {
      if (DateUtils.isSameDay(start, DateTime.now())) {
        return 'Hari ini ($count)';
      } else {
        return "${DateFormat("d MMMM yyyy", "id_ID").format(start ?? DateTime.now())} ($count)";
      }
    } else {
      return "${DateFormat("d MMMM", "id_ID").format(start!)} - ${DateFormat("d MMMM yyyy", "id_ID").format(end!)} ($count)";
    }
  } else if (mode == 1) {
    // Bulanan
    return "${DateFormat("d MMMM", "id_ID").format(start!)} - ${DateFormat("d MMMM yyyy", "id_ID").format(end!)} ($count)";
  } else if (mode == 2) {
    // Tahunan
    return "Tahun ${DateFormat("d MMMM yyyy", "id_ID").format(start!)} - ${DateFormat("d MMMM yyyy", "id_ID").format(end!)} ($count)";
  } else {
    // fallback
    return "${DateFormat("d MMMM yyyy", "id_ID").format(start ?? DateTime.now())} - ${DateFormat("d MMMM yyyy", "id_ID").format(end ?? DateTime.now())} ($count)";
  }
}

Map<String, DateTime?> normalizeDateRange({
  required int mode,
  required PickerDateRange? selectedDate,
}) {
  DateTime? start = selectedDate?.startDate;
  DateTime? end   = selectedDate?.endDate ?? start;

  if (start != null && end != null) {
    if (mode == 1) {
      // Bulanan
      start = DateTime(start.year, start.month, 1);
      end   = DateTime(end.year, end.month + 1, 0);
    } else if (mode == 2) {
      // Tahunan
      start = DateTime(start.year, 1, 1);
      end   = DateTime(end.year, 12, 31);
    }
  }

  return {
    'start': start,
    'end': end,
  };
}

// Hitung recap per payment method
Map<String, int> groupByPaymentMethod(List<Appt> appts) {
  final result = <String, int>{};
  for (final a in appts) {
    final method = a.paymentMethod ?? 'Unknown';
    final amount = a.totalPrice ?? 0;
    result[method] = (result[method] ?? 0) + amount;
  }
  return result;
}

String formatDigit(String value) {
  final NumberFormat uang = NumberFormat('#,###', 'id_ID');

  if (value.isEmpty) return '';
  value = value.replaceAll('.', ''); 
  int number = int.tryParse(value) ?? 0;

  return uang.format(number);
} 

TextInputFormatter formatUang() {
  return TextInputFormatter.withFunction((oldValue, newValue) {
    String formattedValue = formatDigit(newValue.text);
    return TextEditingValue(
      text: formattedValue,
      selection: TextSelection.collapsed(offset: formattedValue.length),
    );
  });
}

TextInputFormatter formatPhone() {
  return TextInputFormatter.withFunction((oldValue, newValue) {
    String digits = newValue.text.replaceAll(RegExp(r'\D'), ''); // hanya angka
    String formatted = '';

    if (digits.length <= 9) {
      // xxx-xxx-xxx
      final part1 = digits.length >= 3 ? digits.substring(0, 3) : digits;
      final part2 = digits.length > 3 ? digits.substring(3) : '';
      formatted = part2.isNotEmpty ? '$part1-$part2' : part1;
    } else if (digits.length <= 10) {
      // xxx-xxxx-xxx
      final part1 = digits.substring(0, 3);
      final part2 = digits.substring(3, 7);
      final part3 = digits.substring(7);
      formatted = '$part1-$part2${part3.isNotEmpty ? '-$part3' : ''}';
    } else if (digits.length <= 11) {
      // xxx-xxxx-xxxx
      final part1 = digits.substring(0, 3);
      final part2 = digits.substring(3, 7);
      final part3 = digits.substring(7);
      formatted = '$part1-$part2-$part3';
    } else {
      // xxx-xxxx-xxxxx
      final part1 = digits.substring(0, 3);
      final part2 = digits.substring(3, 7);
      final part3 = digits.substring(7);
      formatted = '$part1-$part2-$part3';
    }

    return TextEditingValue(
      text: formatted,
      selection: TextSelection.collapsed(offset: formatted.length),
    );
  });
}

String formatPhoneNumber(String input) {
  String digits = input.replaceAll(RegExp(r'\D'), ''); // ambil hanya angka
  String formatted = '';

  if (digits.length <= 9) {
    // xxx-xxx-xxx
    final part1 = digits.length >= 3 ? digits.substring(0, 3) : digits;
    final part2 = digits.length > 3 ? digits.substring(3) : '';
    formatted = part2.isNotEmpty ? '$part1-$part2' : part1;
  } else if (digits.length <= 10) {
    // xxx-xxxx-xxx
    final part1 = digits.substring(0, 3);
    final part2 = digits.substring(3, 7);
    final part3 = digits.substring(7);
    formatted = '$part1-$part2${part3.isNotEmpty ? '-$part3' : ''}';
  } else if (digits.length <= 11) {
    // xxx-xxxx-xxxx
    final part1 = digits.substring(0, 3);
    final part2 = digits.substring(3, 7);
    final part3 = digits.substring(7);
    formatted = '$part1-$part2-$part3';
  } else {
    // xxx-xxxx-xxxxx
    final part1 = digits.substring(0, 3);
    final part2 = digits.substring(3, 7);
    final part3 = digits.substring(7);
    formatted = '$part1-$part2-$part3';
  }

  return formatted;
}

Future<void> printTransaction(BuildContext context, Appt appt, Shop shop) async {
  try {
    // 2. Ambil printer tersimpan
    final prefs = await SharedPreferences.getInstance();
    final lastAddress = prefs.getString('last_printer');
    final lastName = prefs.getString('last_printer_name') ?? 'Saved Printer';

    await Future.delayed(const Duration(milliseconds: 500));

    // 3. Connect ke printer
    bool connected = await PrintBluetoothThermal.connect(macPrinterAddress: lastAddress!);
    if (!connected) {
      if (context.mounted) {
        showAlert(
          context,
          title: 'Kesalahan',
          content: 'Gagal connect ke $lastName',
        );
      }
      return;
    }

    final profile = await CapabilityProfile.load();
    final generator = Generator(PaperSize.mm58, profile);

    List<int> bytes = [];
    // bytes += generator.imageRaster(image);

    bytes += generator.text(
      'Rocket Car Wash',
      styles: const PosStyles(
        height: PosTextSize.size2,
        width: PosTextSize.size2,
        bold: true,
        align: PosAlign.center
      ),
    );

    bytes += generator.text(
      '& Detailing',
      styles: const PosStyles(
        height: PosTextSize.size2,
        width: PosTextSize.size2,
        bold: true,
        align: PosAlign.center
      ),
    );

    bytes += generator.feed(1);

    bytes += generator.text(
      shop.address ?? '',
      styles: const PosStyles(
        fontType: PosFontType.fontB,
        align: PosAlign.center
      ),
    );

    bytes += generator.feed(1);

    bytes += generator.text(
      shop.phone ?? '',
      styles: const PosStyles(
        fontType: PosFontType.fontB,
        align: PosAlign.center
      ),
    );

    bytes += generator.feed(1);

    bytes += generator.row([
      PosColumn(
        text: 'Metode pembayaran',
        width: 6,
        styles: const PosStyles(
          align: PosAlign.left, 
        ),
      ),
      PosColumn(
        text: appt.paymentMethod ?? '',
        width: 6,
        styles: const PosStyles(
          align: PosAlign.right, 
          bold: true
        ),
      ),
    ]);

    bytes += generator.row([
      PosColumn(
        text: 'Waktu pembayaran',
        width: 6,
        styles: const PosStyles(align: PosAlign.left),
      ),
      PosColumn(
        text: DateFormat('d MMMM yyyy', 'id_ID').format(appt.createdAt ?? DateTime.now()),
        width: 6,
        styles: const PosStyles(align: PosAlign.right),
      ),
    ]);

    bytes += generator.row([
      PosColumn(
        text: 'ID Transaksi',
        width: 6,
        styles: const PosStyles(align: PosAlign.left),
      ),
      PosColumn(
        text: appt.id ?? '',
        width: 6,
        styles: const PosStyles(align: PosAlign.right),
      ),
    ]);

    bytes += generator.row([
      PosColumn(
        text: 'Kendaraan',
        width: 6,
        styles: const PosStyles(align: PosAlign.left),
      ),
      PosColumn(
        text: appt.car?.plate ?? '',
        width: 6,
        styles: const PosStyles(align: PosAlign.right),
      ),
    ]);

    // bytes += generator.row([
    //   PosColumn(
    //     text: 'Ukuran Kendaraan',
    //     width: 6,
    //     styles: PosStyles(align: PosAlign.left),
    //   ),
    //   PosColumn(
    //     text: appt.car?.size ?? '',
    //     width: 6,
    //     styles: PosStyles(align: PosAlign.right),
    //   ),
    // ]);

    // bytes += generator.row([
    //   PosColumn(
    //     text: 'Tanggal Booking',
    //     width: 6,
    //     styles: PosStyles(
    //       align: PosAlign.left
    //     ),
    //   ),
    //   PosColumn(
    //     text: DateFormat("d MMMM yyyy", "id_ID").format(parseSlotKeyDate(appt.slotKeys![0])!),
    //     width: 6,
    //     styles: PosStyles(
    //       align: PosAlign.right, 
    //       bold: true
    //     ),
    //   ),
    // ]);

    // bytes += generator.row([
    //   PosColumn(
    //     text: 'Jam Booking',
    //     width: 6,
    //     styles: PosStyles(
    //       align: PosAlign.left,
    //     ),
    //   ),
    //   PosColumn(
    //     text: buildTimeRange(appt.slotKeys!),
    //     width: 6,
    //     styles: PosStyles(
    //       align: PosAlign.right, 
    //       bold: true
    //     ),
    //   ),
    // ]);

    bytes += generator.feed(1);

    for (var service in appt.services!) {
      final price = service.price?[appt.car?.size?.toLowerCase()] ?? 0;
      bytes += generator.row([
        PosColumn(
          text: service.name ?? '',
          width: 6, // setengah lebar
          styles: const PosStyles(
            align: PosAlign.left, 
            bold: true
          ),
        ),
        PosColumn(
          text: ' Rp. ${NumberFormat.decimalPattern('id').format(price)}',
          width: 6, // setengah lebar
          styles: const PosStyles(
            align: PosAlign.right,
            bold: true
          ),
        ),
      ]);
    }

    bytes += generator.feed(1);

    bytes += generator.row([
      PosColumn(
        text: 'Total',
        width: 6,
        styles: const PosStyles(
          align: PosAlign.left, 
          bold: true
        ),
      ),
      PosColumn(
        text: "Rp. ${NumberFormat.decimalPattern('id').format(appt.totalPrice)}",
        width: 6,
        styles: const PosStyles(
          align: PosAlign.right, 
          bold: true
        ),
      ),
    ]);

    bytes += generator.cut();

    // 7. Kirim ke printer
    await PrintBluetoothThermal.writeBytes(bytes);

    await PrintBluetoothThermal.disconnect;

    if (context.mounted) {
      showSuccess(context, content: 'Cetak Selesai');
    }
  } catch (e) {
    if (context.mounted) {
      showAlert(context, title: 'Kesalahan', content: 'Gagal print, coba lagi nanti');
    }
  }
}

Future<bool> checkBluetoothPermissions() async {
  if (await Permission.bluetoothScan.request().isDenied ||
      await Permission.bluetoothConnect.request().isDenied ||
      await Permission.locationWhenInUse.request().isDenied) {
    return false;
  }
  return true;
}


Future<void> handlePrintButton(BuildContext context, Appt appt, Shop shop) async {
  final prefs = await SharedPreferences.getInstance();
  final lastAddress = prefs.getString('last_printer');

  if (lastAddress == null || lastAddress.isEmpty) {
    // belum ada saved printer -> ambil paired devices
    final List<BluetoothInfo> devices = await PrintBluetoothThermal.pairedBluetooths;

    if (devices.isEmpty) {
      if (context.mounted) {
        showAlert(
          context, 
          title: 'Kesahalan', 
          content: 'Tidak ada printer yang ditemukan'
        );
      }
      return;
    }

    if (context.mounted) {
      final selected = await showDialog<BluetoothInfo>(
        context: context,
        builder: (ctx) => AlertDialog(
          title: const Text('Pilih Printer'),
          content: SizedBox(
            width: double.maxFinite,
            child: ListView.builder(
              shrinkWrap: true,
              itemCount: devices.length,
              itemBuilder: (c, i) {
                final d = devices[i];
                return ListTile(
                  title: Text(d.name),
                  subtitle: Text(d.macAdress),
                  onTap: () => Navigator.pop(ctx, d),
                );
              },
            ),
          ),
        ),
      );

      if (selected != null) {
        // simpan address + name
        await prefs.setString('last_printer', selected.macAdress);
        await prefs.setString('last_printer_name', selected.name);

        if(context.mounted) {
          await printTransaction(context, appt, shop);
        }
      }
    }
  } else {
    // sudah ada saved printer -> langsung cetak
    if (context.mounted) {
      await printTransaction(context, appt, shop);
    }
  }
}

Future<void> captureAndShare(Appt appt) async {
  final controller = ScreenshotController();
  final bytes = await controller.captureFromWidget(
    Material(
      child: Directionality(
        textDirection: ui.TextDirection.ltr,
        child: TransactionShare(
          appt: appt
        ),
      ),
    ),
    pixelRatio: 2.0,
  );

  final xfile = XFile.fromData(
    bytes,
    name: 'transaction.png',
    mimeType: 'image/png',
  );

  await SharePlus.instance.share(
    ShareParams(
      text: 'Ini struk transaksi saya',
      files: [xfile],
    ),
  );
}

Map<String, String> splitName(String? fullName) {
  if (fullName == null || fullName.trim().isEmpty) {
    return {'first_name': 'Customer', 'last_name': ''};
  }

  final parts = fullName.trim().split(RegExp(r'\s+')); // pisah berdasarkan spasi

  if (parts.length == 1) {
    return {'first_name': parts[0], 'last_name': ''};
  } else if (parts.length == 2) {
    return {'first_name': parts[0], 'last_name': parts[1]};
  } else {
    return {'first_name': parts.first, 'last_name': parts.last};
  }
}

Future<Uint8List> getKey() async {
  Uint8List? key = await loadKey();
  if (key == null) {
    key = generateEncryptionKey();
    await saveKey(key);
  }
  return key;
}

Future<List<LocalNotification>> getCachedNotifications() async {
  final box = await Hive.openBox<LocalNotificationHive>(
    'notifications',
    encryptionCipher: HiveAesCipher(await getKey()),
  );

  return box.values.map((e) => e.toLocalNotification()).toList();
}

/// Listener Firestore → Hive
Stream<List<LocalNotification>> listenNotifications({
  required String userId,
  required String role,
}) async* {
  final box = await Hive.openBox<LocalNotificationHive>(
    'notifications',
    encryptionCipher: HiveAesCipher(await getKey()),
  );

  // Stream user-specific
  final userStream = FirebaseFirestore.instance
      .collection('users')
      .doc(userId)
      .collection('notifications')
      .orderBy('createdAt', descending: true)
      .snapshots();

  // Stream role-specific
  final roleStream = FirebaseFirestore.instance
      .collection('notifications')
      .where('role', isEqualTo: role)
      .orderBy('createdAt', descending: true)
      .snapshots();

  // Gabungkan 2 stream
  final merged = StreamGroup.merge([userStream, roleStream]);

  await for (final snapshot in merged) {
    for (final change in snapshot.docChanges) {
      final data = change.doc.data();
      if (data == null) continue;

      final notif = LocalNotification.fromFirestore(change.doc.id, data);
      final notifHive = LocalNotificationHive.fromLocalNotification(notif);

      switch (change.type) {
        case DocumentChangeType.added:
        case DocumentChangeType.modified:
          final existing = box.get(notif.id);
          final merged = (existing != null)
              ? notifHive.copyWith(
                  isRead: existing.isRead,
                )
              : notifHive;

          await box.put(notif.id, merged);

          break;
        case DocumentChangeType.removed:
          await box.delete(notif.id);
          break;
      }
    }

    // Setelah apply snapshot → return semua notifikasi di Hive
    yield box.values.map((e) => e.toLocalNotification()).toList();
  }
}

String formatToShort(num value) {
  String format(num v) {
    // maksimal 2 desimal, hapus trailing .0 atau .00
    return v
        .toStringAsFixed(2)
        .replaceFirst(RegExp(r'\.?0+$'), '');
  }

  if (value >= 1000000000) {
    return '${format(value / 1000000000)} m';
  } else if (value >= 1000000) {
    return '${format(value / 1000000)} jt';
  } else if (value >= 1000) {
    return '${format(value / 1000)} k';
  }

  return value.toString();
}
