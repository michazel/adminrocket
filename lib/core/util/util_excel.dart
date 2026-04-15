import 'dart:io';

import 'package:adminrocket/model/appt/appt.dart';
import 'package:open_file/open_file.dart';
import 'package:path_provider/path_provider.dart';
import 'package:syncfusion_flutter_xlsio/xlsio.dart' as xlsio;

Future<void> exportAppt(List<Appt> appts) async {
  final workbook = xlsio.Workbook();

  // Sheet 1: Detail Transaksi
  final sheetDetail = workbook.worksheets[0];
  sheetDetail.name = 'Detail Transaksi';
  final headers = [
    'User Name','Car Brand','Car Plate','Shift',
    'Payment Method','Payment Name','Total Price','Created At',
  ];
  for (int c = 0; c < headers.length; c++) {
    sheetDetail.getRangeByIndex(1, c + 1).setText(headers[c]);
    sheetDetail.getRangeByIndex(1, c + 1).cellStyle.bold = true;
  }
  for (int i = 0; i < appts.length; i++) {
    final appt = appts[i];
    final row = i + 2;
    sheetDetail.getRangeByIndex(row, 1).setText(appt.user?.name ?? '');
    sheetDetail.getRangeByIndex(row, 2).setText(appt.car?.brand ?? '');
    sheetDetail.getRangeByIndex(row, 3).setText(appt.car?.plate ?? '');
    sheetDetail.getRangeByIndex(row, 4).setText(appt.shift ?? '');
    sheetDetail.getRangeByIndex(row, 5).setText(appt.paymentMethod ?? '');
    sheetDetail.getRangeByIndex(row, 6).setText(appt.paymentName ?? '');
    sheetDetail.getRangeByIndex(row, 7).setNumber((appt.totalPrice ?? 0).toDouble());
    sheetDetail.getRangeByIndex(row, 8).setDateTime(appt.createdAt ?? DateTime.now());
    sheetDetail.getRangeByIndex(row, 8).numberFormat = 'dd/MM/yyyy HH:mm';
  }

  // Sheet 2: Rekap Pendapatan (mirip pivot)
  final sheetRekap = workbook.worksheets.addWithName('Rekap Pendapatan');
  sheetRekap.getRangeByIndex(1, 1).setText('Shift');
  sheetRekap.getRangeByIndex(1, 2).setText('Payment Method');
  sheetRekap.getRangeByIndex(1, 3).setText('Total Pendapatan');
  sheetRekap.getRangeByIndex(1, 1, 1, 3).cellStyle.bold = true;

  // Grouping manual
  final Map<String, Map<String, double>> grouping = {};
  for (final appt in appts) {
    final shift = appt.shift ?? 'Unknown';
    final pay = appt.paymentMethod ?? 'Unknown';
    final price = (appt.totalPrice ?? 0).toDouble();
    grouping.putIfAbsent(shift, () => {});
    grouping[shift]![pay] = (grouping[shift]![pay] ?? 0) + price;
  }

  // Tulis ke Excel
  int row = 2;
  grouping.forEach((shift, payments) {
    payments.forEach((pay, total) {
      sheetRekap.getRangeByIndex(row, 1).setText(shift);
      sheetRekap.getRangeByIndex(row, 2).setText(pay);
      sheetRekap.getRangeByIndex(row, 3).setNumber(total);
      row++;
    });
  });

  sheetRekap.autoFitColumn(1);
  sheetRekap.autoFitColumn(2);
  sheetRekap.autoFitColumn(3);

  // Save
  final bytes = workbook.saveAsStream();
  workbook.dispose();

  final dir = await getApplicationDocumentsDirectory();
  final path = '${dir.path}/laporan_grouped.xlsx';
  final file = File(path);
  await file.writeAsBytes(bytes, flush: true);
  await OpenFile.open(path);
}
