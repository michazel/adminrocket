import 'package:adminrocket/core/util.dart';
import 'package:adminrocket/model/appt/appt.dart';
import 'package:adminrocket/model/shop/shop.dart';
import 'package:adminrocket/view/blocs/appointment/appointment_bloc.dart';
import 'package:adminrocket/view/blocs/setting/setting_bloc.dart';
import 'package:adminrocket/view/widgets/overlays/show_filter.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:adminrocket/core/custom/custom_colors.dart';
import 'package:adminrocket/core/ext.dart';
import 'package:adminrocket/view/blocs/filter/filter_bloc.dart';
import 'package:adminrocket/view/widgets/containers/container_menu.dart';
import 'package:adminrocket/view/widgets/containers/container_transaction.dart';
import 'package:intl/intl.dart';

@RoutePage()
class TransactionHistoryPage extends StatelessWidget {
  final String userId;

  const TransactionHistoryPage({
    super.key,
    required this.userId
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(  
        children: [
          Container(  
            height: 56,
            width: MediaQuery.of(context).size.width,
            color: Colors.white,
            margin: const EdgeInsets.symmetric(horizontal: 4),
            child: Row(  
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
                const Text(  
                  'Riwayat Transaksi',
                  style: TextStyle(  
                    fontWeight: FontWeight.bold,
                    fontSize: 20
                  )
                ),
                IconButton(  
                  onPressed: () {
                    showFilter(context);
                  },
                  icon: const Icon(Icons.filter_alt_rounded),
                  splashColor: Colors.transparent,
                  highlightColor: Colors.transparent,
                )
              ]
            )
          ),
          SizedBox(  
            height: 40,
            width: MediaQuery.of(context).size.width,
            child: BlocSelector<FilterBloc, FilterState, String>(
              selector: (state) => state.selectedType!,
              builder: (_, type) => ScrollConfiguration(
                behavior: const ScrollBehavior().copyWith(overscroll: false),
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(  
                    children: [
                      0.width12,
                      ContainerMenu(
                        menu: 'Semua',
                        type: type,
                        onSelected: (_) {
                          context.read<FilterBloc>().add(const FilterEvent.onTypeChange(
                            type: 'Semua'
                          ));
                        },
                      ),
                      0.width8,
                      ContainerMenu(
                        menu: 'Dalam Process',
                        type: type,
                        onSelected: (_) {
                          context.read<FilterBloc>().add(const FilterEvent.onTypeChange(
                            type: 'Dalam Process'
                          ));
                        },
                      ),
                      0.width8,
                      ContainerMenu(
                        menu: 'Berhasil',
                        type: type,
                        onSelected: (_) {
                          context.read<FilterBloc>().add(const FilterEvent.onTypeChange(
                            type: 'Berhasil'
                          ));
                        },
                      ),
                      0.width8,
                      ContainerMenu(
                        menu: 'Gagal',
                        type: type,
                        onSelected: (_) {
                          context.read<FilterBloc>().add(const FilterEvent.onTypeChange(
                            type: 'Gagal'
                          ));
                        },
                      ),
                      12.width12
                    ],
                  ),
                ),
              ),
            )
          ),
          const Divider(
            color: CustomColors.semiWhite,
            thickness: 1, 
          ),
          Expanded(
            child: SafeArea(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: ScrollConfiguration(
                  behavior: const ScrollBehavior().copyWith(overscroll: false),
                  child: SingleChildScrollView(
                    child: BlocBuilder<FilterBloc, FilterState>(
                      builder: (_, state) {
                        return BlocSelector<SettingBloc, SettingState, Shop?>(
                          selector: (state) => state.shop,
                          builder: (_, shop) => BlocSelector<AppointmentBloc, AppointmentState, List<Appt>>(
                            selector: (state) => state.appts,
                            builder: (_, appts) {
                              // Filter sesuai type
                              final range = normalizeDateRange(
                                mode: state.mode ?? 0,
                                selectedDate: state.selectedDate,
                              );
                  
                              final filtered = filterAppts(
                                appts: appts,
                                userId: userId,
                                statusAppt: state.selectedType,
                                selectedServices: state.selectedServices?.toList(),
                                start: range['start'],
                                end: range['end'],
                              );
                  
                              // Kelompokkan berdasarkan tanggal createdAt
                              final grouped = <String, List<Appt>>{};
                              final today = DateTime.now();
                          
                              for (final appt in filtered) {
                                if (appt.slotKeys == null || appt.slotKeys!.isEmpty) continue;
                                final created = parseSlotKeyDate(appt.slotKeys![0]);
                                if (created == null) continue;
                                final isToday = created.year == today.year &&
                                    created.month == today.month &&
                                    created.day == today.day;
                          
                                final key = isToday
                                    ? 'Hari Ini'
                                    : DateFormat('d MMMM yyyy', 'id_ID').format(created);
                          
                                grouped.putIfAbsent(key, () => []).add(appt);
                              }

                              final entries = grouped.entries.toList();

                              entries.sort((a, b) {
                                if (a.key == 'Hari Ini') return -1;
                                if (b.key == 'Hari Ini') return 1;

                                final dateA = DateFormat('d MMMM yyyy', 'id_ID').parse(a.key);
                                final dateB = DateFormat('d MMMM yyyy', 'id_ID').parse(b.key);

                                return dateB.compareTo(dateA);
                              });
                          
                              return Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: entries.map((entry) {
                                  final dateLabel = entry.key;
                                  final items = entry.value;
                          
                                  return Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      0.height4,
                                      Text(
                                        dateLabel,
                                        style: const TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 16,
                                        ),
                                      ),
                                      0.height12,
                                      ...items.map((appt) => Padding(
                                        padding: const EdgeInsets.only(bottom: 12),
                                        child: ContainerTransaction(
                                          appt: appt,
                                          shop: shop ?? const Shop()
                                        ),
                                      )),
                                    ],
                                  );
                                }).toList(),
                              );
                            },
                          ),
                        );
                      },
                    )
                  ),
                ),
              ),
            ),
          )
        ]
      ),
    );
  }
}