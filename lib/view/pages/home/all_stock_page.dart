import 'package:adminrocket/core/custom/custom_colors.dart';
import 'package:adminrocket/core/ext.dart';
import 'package:adminrocket/core/role_manager.dart';
import 'package:adminrocket/model/stock/stock.dart';
import 'package:adminrocket/view/blocs/stock/stock_bloc.dart';
import 'package:adminrocket/view/widgets/buttons/btn.dart';
import 'package:adminrocket/view/widgets/choose_custom/custom_slide.dart';
import 'package:adminrocket/view/widgets/containers/container_stock.dart';
import 'package:adminrocket/view/widgets/overlays/show_cu_stock.dart';
import 'package:auto_route/annotations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

@RoutePage()
class AllStockPage extends StatefulWidget {
  const AllStockPage({super.key});

  @override
  State<AllStockPage> createState() => _AllStockPageState();
}

class _AllStockPageState extends State<AllStockPage> {
  final TextEditingController searchController = TextEditingController();
  final ValueNotifier<int> selectedIndex = ValueNotifier(0);

  @override
  void dispose() {
    searchController.dispose();
    selectedIndex.dispose();

    super.dispose();
  } 

  @override
  Widget build(BuildContext context) {
    return SafeArea(  
      child: ScrollConfiguration(
        behavior: const ScrollBehavior().copyWith(overscroll: false),
        child: SingleChildScrollView(
          child: Column(  
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: SizedBox(
                  height: 45,
                  child: Row(
                    children: [
                      Expanded(
                        child: TextField(  
                          controller: searchController,
                          onChanged: (val) {
                            context.read<StockBloc>().add(StockEvent.onSearchStock(
                              query: val,
                            ));
                          },
                          decoration: const InputDecoration(
                            fillColor: Color.fromRGBO(240, 240, 240, 1),
                            hintText: 'Cari Bedasarkan Nama',
                            hintStyle: TextStyle(  
                              fontSize: 12,
                              color: CustomColors.darkGrey,
                              fontWeight: FontWeight.normal
                            ),
                            suffixIcon: Icon(Icons.search),
                            contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 2),
                          ),
                        ),
                      ),
                      if(RoleManager().isOwner()) 0.width12,
                      if(RoleManager().isOwner()) Btn(  
                        onTap: () {
                          showCuStock(
                            context,
                            isAdd: true
                          );
                        },
                        colorBtn: CustomColors.primaryColor,
                        textColor: Colors.white,
                        text: 'Tambah',
                        icon: Icons.add,
                        iconColor: Colors.white,
                        fontSize: 14,
                        borderRadius: BorderRadius.circular(15),
                      ),
                    ],
                  ),
                ),
              ),
              0.height12,
              Container(
                width: MediaQuery.of(context).size.width,
                height: 0.5,
                color: CustomColors.grey
              ),
              0.height20,
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: CustomColors.semiWhite,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Kategori Stok',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(
                        height: 200,
                        child: ValueListenableBuilder(
                          valueListenable: selectedIndex,
                          builder: (_, filterIndex, __) {
                            return BlocSelector<StockBloc, StockState, List<Stock>>(
                              selector: (state) => state.searchedStocks,
                              builder: (_, searchedStocks) => BlocSelector<StockBloc, StockState, List<Stock>>(
                                selector: (state) => state.stocks,
                                builder: (_, stocks) {
                                  final query = searchController.text;
                                  final stocksToShow = query.isEmpty
                                      ? stocks
                                      : searchedStocks;
                              
                                  final filtered = stocksToShow.where((s) {
                                    if (filterIndex == 0) {
                                      return s.type == 'Supplies';
                                    } else {
                                      return s.type == 'Goods';
                                    }
                                  }).toList();
                                      
                                  // 2. Hitung kategori stok
                                  int aman = filtered.where((s) => (s.qty ?? 0) > 5).length;
                                  int menipis = filtered.where((s) => (s.qty ?? 0) > 0 && (s.qty ?? 0) <= 5).length;
                                  int habis = filtered.where((s) => (s.qty ?? 0) == 0).length;
                                      
                                  // 3. Buat data chart
                                  final List<_ChartData> data = [
                                    _ChartData('Aman', aman, Colors.green),
                                    _ChartData('Menipis', menipis, Colors.orange),
                                    _ChartData('Habis', habis, Colors.red),
                                  ].where((d) => d.value > 0).toList();
                                      
                                  final totalItem = data.fold<int>(0, (sum, d) => sum + d.value);
                                      
                                  return SfCircularChart(
                                    margin: EdgeInsets.zero,
                                    legend: const Legend(
                                      isVisible: true,
                                      overflowMode: LegendItemOverflowMode.wrap,
                                      position: LegendPosition.right,
                                      iconHeight: 12,
                                      iconWidth: 12,
                                      textStyle: TextStyle(fontSize: 12),
                                    ),
                                    series: <CircularSeries>[
                                      DoughnutSeries<_ChartData, String>(
                                        dataSource: data,
                                        pointColorMapper: (_ChartData d, _) => d.color,
                                        xValueMapper: (_ChartData d, _) => d.label,
                                        yValueMapper: (_ChartData d, _) => d.value,
                                        dataLabelMapper: (_ChartData d, _) => d.value.toString(),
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
                                    annotations: <CircularChartAnnotation>[
                                      CircularChartAnnotation(
                                        widget: Column(
                                          mainAxisAlignment: MainAxisAlignment.center,
                                          children: [
                                            Text(
                                              '$totalItem item',
                                              style: const TextStyle(
                                                fontSize: 14,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  );
                                },
                              ),
                            );
                          },
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        child: Row(  
                          children: [
                            Container(  
                              height: 10,
                              width: 10,
                              decoration: const BoxDecoration(
                                color: CustomColors.green,
                                shape: BoxShape.circle
                              ),
                            ),
                            0.width4,
                            const Text(  
                              '> 5 Item'
                            ),
                            const Spacer(flex: 1),
                            Container(  
                              height: 10,
                              width: 10,
                              decoration: const BoxDecoration(
                                color: Colors.orange,
                                shape: BoxShape.circle
                              ),
                            ),
                            0.width4,
                            const Text(  
                              '<= 5 Item'
                            ),
                            const Spacer(flex: 1),
                            Container(  
                              height: 10,
                              width: 10,
                              decoration: const BoxDecoration(
                                color: CustomColors.primaryColor,
                                shape: BoxShape.circle
                              ),
                            ),
                            0.width4,
                            const Text(  
                              '0 Item'
                            ),
                          ],
                        ),
                      )
                    ],
                  ),
                ),
              ),
              0.height20,
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: ValueListenableBuilder(
                  valueListenable: selectedIndex,
                  builder: (_, val, child) => CustomSlide(  
                    selectedIndex: val,
                    items: const ['Bahan', 'Barang'],
                    fontSize: 14,
                    onChange: (val) {
                      selectedIndex.value = val;
                    },
                  ),
                ),
              ),
              0.height20,
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: BlocSelector<StockBloc, StockState, List<Stock>>(
                  selector: (state) => state.searchedStocks,
                  builder: (_, searchedStocks) => BlocSelector<StockBloc, StockState, List<Stock>>(
                    selector: (state) => state.stocks,
                    builder: (_, stocks) {
                      final query = searchController.text;
                      final stocksToShow = query.isEmpty
                          ? stocks
                          : searchedStocks;
                  
                      return ValueListenableBuilder(
                        valueListenable: selectedIndex,
                        builder: (_, index, child) {
                          final today = DateTime.now();
                          final type = index == 0 ? 'Supplies' : 'Goods';
                          final filtered = stocksToShow.where((s) => s.type == type).toList();

                          if (filtered.isEmpty) {
                            return const Text('Tidak ada hasil');
                          }

                          final grouped = <String, List<Stock>>{};

                          for (final stock in filtered) {
                            final date = stock.createdAt; // sesuaikan field

                            final isToday =
                                date!.year == today.year &&
                                date.month == today.month &&
                                date.day == today.day;

                            final key = isToday
                                ? 'Hari Ini'
                                : DateFormat('d MMMM yyyy', 'id_ID').format(date);

                            grouped.putIfAbsent(key, () => []).add(stock);
                          }

                          final entries = grouped.entries.toList();

                          entries.sort((a, b) {
                            if (a.key == 'Hari Ini') return -1;
                            if (b.key == 'Hari Ini') return 1;

                            final dateA = DateFormat('d MMMM yyyy', 'id_ID').parse(a.key);
                            final dateB = DateFormat('d MMMM yyyy', 'id_ID').parse(b.key);

                            return dateA.compareTo(dateB);
                          });
                  
                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              for (final entry in entries) ...[
                                Row(
                                  children: [
                                    Text(
                                      entry.key,
                                      style: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 16,
                                      ),
                                    ),
                                    0.width8,
                                    Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1),
                                      decoration: BoxDecoration(
                                        color: CustomColors.primaryColor,
                                        borderRadius: BorderRadius.circular(50), 
                                      ),
                                      child: Text(
                                        entry.value.length.toString(),
                                        style: const TextStyle(
                                          color: Colors.white,
                                          fontSize: 12,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                0.height12,
                                ...entry.value.map(
                                  (stock) => ContainerStock(
                                    stock: stock,
                                    readOnly: RoleManager().isAdmin(),
                                  ),
                                ),
                              ],
                            ],
                          );
                        },
                      );
                    },
                  ),
                )
              ),
              0.height12
            ],
          ),
        ),
      ),
    );
  }
}

class _ChartData {
  final String label;
  final int value;
  final Color color;

  _ChartData(this.label, this.value, this.color);
}