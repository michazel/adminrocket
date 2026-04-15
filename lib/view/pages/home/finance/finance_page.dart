import 'package:adminrocket/core/custom/custom_colors.dart';
import 'package:adminrocket/core/custom/custom_svg.dart';
import 'package:adminrocket/core/ext.dart';
import 'package:adminrocket/core/role_manager.dart';
import 'package:adminrocket/core/util.dart';
import 'package:adminrocket/core/util/util_excel.dart';
import 'package:adminrocket/model/appt/appt.dart';
import 'package:adminrocket/model/stock/stock.dart';
import 'package:adminrocket/view/blocs/appointment/appointment_bloc.dart';
import 'package:adminrocket/view/blocs/finance/finance_bloc.dart';
import 'package:adminrocket/view/blocs/stock/stock_bloc.dart';
import 'package:adminrocket/view/widgets/buttons/btn_rotated.dart';
import 'package:adminrocket/view/widgets/choose_custom/custom_slide.dart';
import 'package:adminrocket/view/widgets/containers/container_finance.dart';
import 'package:adminrocket/view/widgets/containers/continer_finance_recap.dart';
import 'package:adminrocket/view/widgets/overlays/show_calendar_range.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:intl/intl.dart';
import 'package:syncfusion_flutter_charts/charts.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';

@RoutePage()
class FinancePage extends StatefulWidget {
  const FinancePage({super.key});

  @override
  State<FinancePage> createState() => _FinancePageState();
}

class _FinancePageState extends State<FinancePage> {
  final List<DateTime> dates = List.generate(7, (i) =>DateTime.now().add(Duration(days: i)));
  final ValueNotifier<Map<String, dynamic>> index = ValueNotifier({
    'indexDate': 0,
    'indexType': 0,
    'selectedType': null,
    'isExport': false
  });

  @override
  void dispose() {
    index.dispose();

    super.dispose();
  }


  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        SafeArea(
          child: Column(
            children: [
              ValueListenableBuilder(
                valueListenable: index,
                builder: (_, val, child) => BlocSelector<AppointmentBloc, AppointmentState, List<Appt>>(
                  selector: (state) => state.appts,
                  builder: (_, appts) => Container(  
                    height: 56,
                    width: MediaQuery.of(context).size.width,
                    color: Colors.white,
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    child: Row(  
                      children: [
                        IconButton(  
                          splashColor: Colors.transparent,
                          highlightColor: Colors.transparent,
                          onPressed: () {
                            context.router.maybePop();
                          },
                          icon: const Icon(
                            Icons.arrow_back_ios_rounded,
                            size: 18,
                          )
                        ),
                        const Spacer(flex: 1),
                        const Center(
                          child: Text(  
                            'Detail Transaksi',
                            style: TextStyle(  
                              fontWeight: FontWeight.bold,
                              fontSize: 20
                            )
                          ),
                        ),
                        const Spacer(flex: 1),
                        if(!RoleManager().isOwner()) const SizedBox(width: 48),
                        if(RoleManager().isOwner()) 
                        if (!val['isExport']) IconButton(  
                          splashColor: Colors.transparent,
                          highlightColor: Colors.transparent,
                          icon: SvgPicture.asset(
                            CustomSvg.download,
                            height: 22,
                            width: 22,
                          ),
                          onPressed: () async {
                            index.value = {
                              ...index.value,
                              'isExport': true
                            };
                            await exportAppt(appts);
                            index.value = {
                              ...index.value,
                              'isExport': false
                            };
                          },
                        ) else Container(
                          height: 48,
                          width: 48,
                          color: Colors.transparent,
                          child: const Center(
                            child: SizedBox(  
                              height: 22,
                              width: 22,
                              child: CircularProgressIndicator(
                                color: CustomColors.primaryColor
                              )
                            ),
                          ),
                        )
                      ]
                    )
                  ),
                ),
              ),
              Expanded(
                child: ScrollConfiguration(
                  behavior: const ScrollBehavior().copyWith(overscroll: false),
                  child: SingleChildScrollView(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      child: Column(  
                        children: [
                          0.height16,
                          BlocSelector<FinanceBloc, FinanceState, PickerDateRange?>(
                            selector: (state) => state.selectedDate,
                            builder: (_, selectedDate) => ValueListenableBuilder(
                              valueListenable: index,
                              builder: (_, val, child) => GestureDetector(
                                onTap: () {
                                  showCalendarRange(
                                    context,
                                    onTap: (data) {
                                      context.read<FinanceBloc>().add(FinanceEvent.onSelectedDateChange(
                                        selectedDate: data['range']
                                      ));
                  
                                      index.value = {
                                        ...index.value,
                                        'indexDate': data['type'] 
                                      };
                                    },
                                  );
                                },
                                child: Container(
                                  width: MediaQuery.of(context).size.width - 24,
                                  color: Colors.transparent,
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    crossAxisAlignment: CrossAxisAlignment.center,
                                    children: [
                                      const Text(  
                                        'Periode',
                                        style: TextStyle(
                                          fontSize: 16, 
                                          fontWeight: FontWeight.bold,
                                          color: Colors.black,
                                        )
                                      ),
                                      0.height4,
                                      if (selectedDate == null ||
                                        selectedDate.startDate == null ||
                                        selectedDate.endDate == null) const Text(
                                        'Belum dipilih',
                                        style: TextStyle(
                                          fontSize: 12,
                                          color: Colors.black,
                                          fontWeight: FontWeight.normal,
                                          fontFamily: 'Inter',
                                          decoration: TextDecoration.none
                                        ),
                                      ),
                                      if (selectedDate != null) Text(
                                        "${DateFormat('d MMMM y', 'id_ID').format(selectedDate.startDate!)} - "
                                        "${DateFormat('d MMMM y', 'id_ID').format(selectedDate.endDate!)}",
                                        style: const TextStyle(
                                          fontSize: 14, 
                                          fontWeight: FontWeight.bold,
                                          color: CustomColors.primaryColor,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ),
                          0.height24,
                          Container(  
                            width: MediaQuery.of(context).size.width - 24,
                            padding: const EdgeInsets.all(24),
                            decoration: BoxDecoration(
                              color: CustomColors.semiWhite,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: ValueListenableBuilder(
                              valueListenable: index,
                              builder: (_, val,child) => BlocSelector<FinanceBloc, FinanceState, PickerDateRange?>(
                                selector: (state) => state.selectedDate,
                                builder: (_, selectedDate) => BlocSelector<StockBloc, StockState, List<Stock>>(
                                  selector: (state) => state.stocks,
                                  builder: (_, stocks) => BlocSelector<AppointmentBloc, AppointmentState, List<Appt>>(
                                    selector: (state) => state.appts,
                                    builder: (_, appts) {
                                      // Tentukan mode: 0 = harian, 1 = bulanan, 2 = tahunan
                                      final mode = val['indexDate'];
                                  
                                      final range = normalizeDateRange(
                                        mode: mode ?? 0, 
                                        selectedDate: selectedDate
                                      );
                                      DateTime? start = range['start'];
                                      DateTime? end   = range['end'];
                                      
                                      final filteredAppt = filterItems<Appt>(
                                        items: appts,
                                        getDate: (a) => parseSlotKeyDate(a.slotKeys!.first),
                                        start: start,
                                        end: end,
                                        where: (a) => a.statusPayment == 'settlement',
                                      );
                  
                                      final filteredStock = filterItems<Stock>(
                                        items: stocks,
                                        getDate: (s) => s.createdAt,
                                        start: start,
                                        end: end,
                                      );
                  
                                      final income = filteredAppt.fold<int>(
                                        0,
                                        (sum, appt) => sum + (appt.totalPrice ?? 0),
                                      );
                                      final expense = filteredStock.fold<int>(  
                                        0,
                                        (sum, stock) => sum + (stock.price ?? 0)
                                      );
                                      final difference = income - expense;
                                                  
                                      return Column(  
                                        children: [
                                          Row(
                                            children: [
                                              Column(  
                                                children: [
                                                  Row(  
                                                    children: [
                                                      Container( 
                                                        height: 10,
                                                        width: 10,
                                                        color: CustomColors.green
                                                      ),
                                                      0.width8,
                                                      const Text(  
                                                        'Pemasukan',
                                                        style: TextStyle( 
                                                          fontSize: 12,
                                                          color: Colors.black,
                                                          fontWeight: FontWeight.normal
                                                        )
                                                      )
                                                    ],
                                                  ),
                                                  0.height12,
                                                  Text(  
                                                    "Rp ${NumberFormat.decimalPattern('id').format(income)}",
                                                    style: const TextStyle(  
                                                      fontSize: 14,
                                                      fontWeight: FontWeight.bold,
                                                      color: Colors.black
                                                    )
                                                  )
                                                ],
                                              ),
                                              const Spacer(flex: 1),
                                              Container(  
                                                width: 1,
                                                height: 60,
                                                color: CustomColors.grey
                                              ),
                                              const Spacer(flex: 1),
                                              Column(  
                                                children: [
                                                  Row(  
                                                    children: [
                                                      Container( 
                                                        height: 10,
                                                        width: 10,
                                                        color: const Color.fromRGBO(186, 22, 22, 1)
                                                      ),
                                                      0.width8,
                                                      const Text(  
                                                        'Pengeluaran',
                                                        style: TextStyle( 
                                                          fontSize: 12,
                                                          color: Colors.black,
                                                          fontWeight: FontWeight.normal
                                                        )
                                                      )
                                                    ],
                                                  ),
                                                  0.height12,
                                                  Text(  
                                                    "Rp ${NumberFormat.decimalPattern('id').format(expense)}",
                                                    style: const TextStyle(  
                                                      fontSize: 14,
                                                      fontWeight: FontWeight.bold,
                                                      color: Colors.black
                                                    )
                                                  )
                                                ],
                                              ),
                                            ],
                                          ),
                                          0.height20,
                                          const Text(  
                                            'Selisih',
                                            style: TextStyle(  
                                              fontSize: 14,
                                              fontWeight: FontWeight.normal,
                                              color: Colors.black
                                            ),
                                          ),
                                          0.height8,
                                          Text(
                                            "${difference >= 0 ? '+' : '-'}Rp ${NumberFormat.decimalPattern('id').format(difference.abs())}",
                                            style: TextStyle(
                                              fontSize: 14,
                                              fontWeight: FontWeight.normal,
                                              color: difference >= 0 ? CustomColors.green : Colors.red,
                                            ),
                                          ),
                                        ],
                                      );
                                    }
                                  ),
                                ),
                              ),
                            ),
                          ),
                          0.height20,
                          ValueListenableBuilder(
                            valueListenable: index,
                            builder: (_, val, child) => CustomSlide(  
                              selectedIndex: val['indexType'] as int,
                              items: const ['Pemasukan', 'Pengeluaran'],
                              fontSize: 14,
                              onChange: (val) {
                                index.value = {
                                  ...index.value,
                                  'indexType': val
                                };
                              },
                            ),
                          ),
                          0.height32,
                          SizedBox(
                            height: 200,
                            child: ValueListenableBuilder(
                              valueListenable: index,
                              builder: (_, val, child) => BlocSelector<FinanceBloc, FinanceState, PickerDateRange?>(
                                selector: (state) => state.selectedDate,
                                builder: (_, selectedDate) => BlocSelector<StockBloc, StockState, List<Stock>>(
                                  selector: (state) => state.stocks,
                                  builder: (_, stocks) => BlocSelector<AppointmentBloc, AppointmentState, List<Appt>>(
                                    selector: (state) => state.appts,
                                    builder: (_, appts) {
                                      final type = val['indexType'] == 0 ? 'Pemasukan' : 'Pengeluaran';
                                      final mode = val['indexDate'];
                                  
                                      final range = normalizeDateRange(
                                        mode: mode ?? 0, 
                                        selectedDate: selectedDate
                                      );
                                      DateTime? start = range['start'];
                                      DateTime? end   = range['end'];
                                  
                                      final filteredAppt = filterItems<Appt>(
                                        items: appts,
                                        getDate: (a) => parseSlotKeyDate(a.slotKeys!.first),
                                        start: start,
                                        end: end,
                                        where: (a) => a.statusPayment == 'settlement',
                                      );
                  
                                      final filteredStock = filterItems<Stock>(
                                        items: stocks,
                                        getDate: (s) => s.createdAt,
                                        start: start,
                                        end: end,
                                      );
                                                  
                                      final isIncome = type == 'Pemasukan';
                                      final recap = isIncome
                                          ? totalPriceByPaymentMethod(filteredAppt) // dari transaksi
                                          : totalPriceByType(filteredStock); // dari stok/pengeluaran
                  
                                      final data = buildChartDataCount(recap);
                                                  
                                      if(recap.isEmpty) {
                                        return const Center(  
                                          child: Text(  
                                            'Tidak Ada Data',
                                            style: TextStyle(  
                                              fontSize: 14,
                                              color: Colors.black,
                                              fontWeight: FontWeight.bold
                                            )
                                          ),
                                        );
                                      }
                                      return SfCircularChart(
                                        margin: EdgeInsets.zero,
                                        series: <CircularSeries>[
                                          DoughnutSeries<ChartData, String>(
                                            dataSource: data,
                                            pointColorMapper: (ChartData data, _) => data.color,
                                            xValueMapper: (ChartData data, _) => '',
                                            yValueMapper: (ChartData data, _) => data.value,
                                            dataLabelMapper: (ChartData data, _) => formatToShort(data.value),
                                            dataLabelSettings: const DataLabelSettings(
                                              isVisible: true,
                                              textStyle: TextStyle(
                                                fontSize: 12,
                                                color: Colors.white,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                            radius: '80%',
                                            innerRadius: '50%',
                                          ),
                                        ],
                                      );
                                    }
                                  ),
                                ),
                              ),
                            )
                          ),
                          0.height16,
                          ValueListenableBuilder(
                            valueListenable: index,
                            builder: (_, val, child) => BlocSelector<FinanceBloc, FinanceState, PickerDateRange?>(
                              selector: (state) => state.selectedDate,
                              builder: (_, selectedDate) => BlocSelector<StockBloc, StockState, List<Stock>>(
                                selector: (state) => state.stocks,
                                builder: (_, stocks) => BlocSelector<AppointmentBloc, AppointmentState, List<Appt>>(
                                  selector: (state) => state.appts,
                                  builder: (_, appts) {
                                    final mode = val['indexDate'];
                                    final type = val['indexType'] == 0 ? 'Pemasukan' : 'Pengeluaran';
                                                
                                    final range = normalizeDateRange(
                                      mode: mode ?? 0, 
                                      selectedDate: selectedDate
                                    );
                                    DateTime? start = range['start'];
                                    DateTime? end = range['end'];
                                
                                    final filteredAppt = filterItems<Appt>(
                                      items: appts,
                                      getDate: (a) => parseSlotKeyDate(a.slotKeys!.first),
                                      start: start,
                                      end: end,
                                      where: (a) => a.statusPayment == 'settlement',
                                    );
                                    final filteredStock = filterItems<Stock>(
                                      items: stocks,
                                      getDate: (s) => s.createdAt,
                                      start: start,
                                      end: end,
                                    );
                  
                                    final isIncome = type == 'Pemasukan';
                                    final recap = isIncome
                                        ? totalPriceByPaymentMethod(filteredAppt) // dari transaksi
                                        : totalPriceByType(filteredStock); // dari stok/pengeluaran
                                    
                                    return Align(
                                      alignment: Alignment.center,
                                      child: Wrap(
                                        alignment: WrapAlignment.center,
                                        spacing: 8,
                                        runSpacing: 12,
                                        children: recap.entries.map((entry) {
                                          final isSelected = val['selectedType'] == entry.key;

                                          return ContinerFinanceRecap(
                                            onTap: () {
                                              if (val['selectedType'] == entry.key) {
                                                index.value = {
                                                  ...index.value,
                                                  'selectedType': null
                                                };
                                              } else {
                                                index.value = {
                                                  ...index.value,
                                                  'selectedType': entry.key
                                                };
                                              }
                                            },
                                            paymentMethod: entry.key, 
                                            price: entry.value,
                                            isSelected: isSelected
                                          );
                                        }).toList(),
                                      ),
                                    );
                                  } 
                                ),
                              ),
                            ),
                          ),
                          0.height24,
                          if(RoleManager().isOwner()) ValueListenableBuilder(
                            valueListenable: index,
                            builder: (_, val, child) => BlocSelector<FinanceBloc, FinanceState, PickerDateRange?>(
                              selector: (state) => state.selectedDate,
                              builder: (_, selectedDate) => BlocSelector<StockBloc, StockState, List<Stock>>(
                                selector: (state) => state.stocks,
                                builder: (_, stocks) => BlocSelector<AppointmentBloc, AppointmentState, List<Appt>>(
                                  selector: (state) => state.appts,
                                  builder: (_, appts) {
                                    final type = val['indexType'] == 0 ? 'Pemasukan' : 'Pengeluaran';
                                                
                                    // Tentukan mode: 0 = harian, 1 = bulanan, 2 = tahunan
                                    final mode = val['indexDate'];
                                                
                                    final range = normalizeDateRange(
                                      mode: mode ?? 0, 
                                      selectedDate: selectedDate
                                    );
                                    DateTime? start = range['start'];
                                    DateTime? end   = range['end'];
                                                
                                    final filteredAppt = filterItems<Appt>(
                                      items: appts,
                                      getDate: (a) => parseSlotKeyDate(a.slotKeys!.first),
                                      start: start,
                                      end: end,
                                      where: (a) => a.statusPayment == 'settlement',
                                    );
                                
                                    final filteredStock = filterItems<Stock>(
                                      items: stocks,
                                      getDate: (s) => s.createdAt,
                                      start: start,
                                      end: end,
                                    );
                                    final isIncome = type == 'Pemasukan';
                  
                                    final title = buildTitle(
                                      mode: mode ?? 0, 
                                      start: start, 
                                      end: end, 
                                      count: isIncome ? filteredAppt.length : filteredStock.length
                                    );
                                    final displayed = val['selectedType'] == null
                                      ? (isIncome ? filteredAppt : filteredStock)
                                      : (isIncome ? filteredAppt : filteredStock).where((o) {
                                        if(isIncome) {
                                          return (o as Appt).paymentMethod == val['selectedType'];
                                        } else {
                                          return (o as Stock).type == val['selectedType'];
                                        }
                                      }).toList();
                                                
                                    return Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Align(
                                          alignment: Alignment.centerLeft,
                                          child: Text(
                                            title,
                                            style: const TextStyle(
                                              fontSize: 14,
                                              fontWeight: FontWeight.bold,
                                              color: Colors.black,
                                            ),
                                          ),
                                        ),
                                        0.height8,
                                        ...displayed.map((a) {
                                          if(type == 'Pemasukan') {
                                            final appt = a as Appt;
                                            return ContainerFinance(
                                              name: appt.user?.name ?? '',
                                              paymentMethod: appt.paymentMethod ?? '',
                                              price: appt.totalPrice ?? 0,
                                              date: DateFormat('d MMMM yyyy', 'id_ID').format(appt.createdAt!),
                                              time: "${DateFormat.Hm('id_ID').format(appt.createdAt!)} WIB",
                                              type: type,
                                            );
                                          } else {
                                            final stock = a as Stock;
                                            return ContainerFinance(
                                              name: stock.name ?? '',
                                              paymentMethod: stock.type ?? '',
                                              price: stock.price ?? 0,
                                              date: DateFormat('d MMMM yyyy', 'id_ID').format(stock.createdAt!),
                                              time: "${DateFormat.Hm('id_ID').format(stock.createdAt!)} WIB",
                                              type: type,
                                            );
                                          }
                                        }),
                                        0.height4,
                                      ],
                                    );
                                  },
                                ),
                              ),
                            ),
                          )
                        ],
                      )
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        if(RoleManager().isOwner()) const Align(  
          alignment: Alignment.bottomRight,
          child: Padding(  
            padding: EdgeInsets.only(bottom: 52, right: 24),
            child: BtnRotated()
          )
        )
      ],
    );
  }
}

class ChartData {
  final String label;
  final num value;
  final Color color;

  ChartData(this.label, this.value, this.color);
}

List<ChartData> buildChartDataCount(Map<String, num> recap) {
  return recap.entries.map((entry) {
    final color = _getColorForPaymentMethod(entry.key);
    return ChartData(entry.key, entry.value, color);
  }).toList();
}

Map<String, int> totalPriceByPaymentMethod(List<Appt> appts) {
  final Map<String, int> result = {};

  for (var appt in appts) {
    final method = appt.paymentMethod ?? 'Unknown';
    final price = appt.totalPrice ?? 0;

    // ✅ Tambahkan total price per method
    result[method] = (result[method] ?? 0) + price;
  }

  return result;
}

Map<String, int> totalPriceByType(List<Stock> stocks) {
  final Map<String, int> result = {};

  for (var stock in stocks) {
    final type = stock.type ?? 'Unknown';
    final price = stock.price ?? 0;

    // Tambahkan total harga per tipe
    result[type] = (result[type] ?? 0) + price;
  }

  return result;
}

Color _getColorForPaymentMethod(String method) {
  switch (method) {
    case 'M-Banking':
      return const Color.fromRGBO(155, 81, 244, 1);
    case 'QRIS':
      return CustomColors.grey;
    case 'Cash':
      return const Color.fromRGBO(39, 174, 96, 1);
    case 'Goods':
      return const Color.fromRGBO(59, 130, 246, 1);
    case 'Supplies':
      return const Color.fromRGBO(245, 158, 11, 1);
    default: 
      return Colors.transparent;
  }
}