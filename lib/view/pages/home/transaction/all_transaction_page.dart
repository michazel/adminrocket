import 'package:adminrocket/core/custom/custom_colors.dart';
import 'package:adminrocket/core/ext.dart';
import 'package:adminrocket/core/util.dart';
import 'package:adminrocket/model/appt/appt.dart';
import 'package:adminrocket/model/shop/shop.dart';
import 'package:adminrocket/model/user/user.dart';
import 'package:adminrocket/view/blocs/appointment/appointment_bloc.dart';
import 'package:adminrocket/view/blocs/filter/filter_bloc.dart';
import 'package:adminrocket/view/blocs/getter/getter_bloc.dart';
import 'package:adminrocket/view/blocs/setting/setting_bloc.dart';
import 'package:adminrocket/view/widgets/containers/container_transaction.dart';
import 'package:adminrocket/view/widgets/overlays/show_filter.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

@RoutePage()
class AllTransactionPage extends StatefulWidget {
  const AllTransactionPage({super.key});

  @override
  State<AllTransactionPage> createState() => _AllTransactionPageState();
}

class _AllTransactionPageState extends State<AllTransactionPage> {
  final TextEditingController searchController = TextEditingController();

  @override
  void dispose() {
    searchController.dispose();

    super.dispose();
  }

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
                  'Pesanan',
                  style: TextStyle(  
                    fontWeight: FontWeight.bold,
                    fontSize: 20
                  )
                ),
                IconButton(  
                  onPressed: () {
                    showFilter(context, useType: false);
                  },
                  icon: const Icon(Icons.filter_alt_rounded),
                  splashColor: Colors.transparent,
                  highlightColor: Colors.transparent,
                )
              ]
            )
          ),
          Expanded(
            child: ScrollConfiguration(
              behavior: const ScrollBehavior().copyWith(overscroll: false),
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      child: TextField(
                        controller: searchController,
                        onChanged: (val) {
                          context.read<AppointmentBloc>().add(
                            AppointmentEvent.onSearchUser(
                              query: val,
                              users: context.read<GetterBloc>().state.users,
                            ),
                          );
                        },
                        decoration: const InputDecoration(
                          fillColor: Color.fromRGBO(240, 240, 240, 1),
                          hintText: 'Cari Bedasarkan Nama Pelanggan',
                          hintStyle: TextStyle(
                            fontSize: 12,
                            color: CustomColors.darkGrey,
                            fontWeight: FontWeight.normal,
                          ),
                          suffixIcon: Icon(Icons.search),
                        ),
                      ),
                    ),
                    0.height20,
                    Container(
                      width: MediaQuery.of(context).size.width,
                      height: 0.5,
                      color: CustomColors.grey,
                    ),
                    0.height20,
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      child: BlocSelector<SettingBloc, SettingState, Shop?>(
                        selector: (state) => state.shop,
                        builder: (_, shop) => BlocSelector<AppointmentBloc, AppointmentState, List<User>>(
                          selector: (state) => state.searchedUsers,
                          builder: (_, searchedUsers) => BlocBuilder<FilterBloc, FilterState>(
                            builder: (_, filterState) => BlocSelector<AppointmentBloc, AppointmentState, List<Appt>>(
                              selector: (state) => state.appts,
                              builder: (_, appts) {
                                DateTime startOfDay(DateTime d) => DateTime(d.year, d.month, d.day);
                                DateTime endOfDay(DateTime d) => DateTime(d.year, d.month, d.day, 23, 59, 59);
                                final today = DateTime.now();
            
                                final range = normalizeDateRange(
                                  mode: filterState.mode ?? 0,
                                  selectedDate: filterState.selectedDate,
                                );
            
                                final DateTime start = range['start'] != null
                                    ? range['start']!
                                    : startOfDay(today);
            
                                final DateTime end = range['end'] != null
                                    ? range['end']!
                                    : endOfDay(today);
            
                                final String? searchName = 
                                    searchedUsers.isNotEmpty ? searchedUsers.first.name : null;
            
                                final filtered = filterAppts(
                                  appts: appts,
                                  statusAppt: ['Dalam Process', 'Berhasil'],
                                  statusPayment: 'pending',
                                  searchName: searchName,
                                  selectedServices: filterState.selectedServices?.toList(),
                                  start: start,
                                  end: end,
                                );
            
                                final grouped = <String, List<Appt>>{};
                                for (final appt in filtered) {
                                  if (appt.slotKeys == null || appt.slotKeys!.isEmpty) continue;
            
                                  final date = parseSlotKeyDate(appt.slotKeys!.first);
                                  if (date == null) continue;
            
                                  final isToday = date.year == today.year &&
                                      date.month == today.month &&
                                      date.day == today.day;
            
                                  final key = isToday
                                      ? 'Hari Ini'
                                      : DateFormat('d MMMM yyyy', 'id_ID').format(date);
            
                                  grouped.putIfAbsent(key, () => []).add(appt);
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
                                  children: entries.map((entry) {
                                    final dateLabel = entry.key;
                                    final items = entry.value;
            
                                    return Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        0.height8,
                                        Row(
                                          children: [
                                            Text(
                                              dateLabel,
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
                                                '${items.length}',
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
                                        ...items.map((appt) => Padding(
                                          padding: const EdgeInsets.only(bottom: 12),
                                          child: ContainerTransaction(
                                            appt: appt,
                                            shop: shop ?? const Shop(),
                                          ),
                                        )),
                                      ],
                                    );
                                  }).toList(),
                                );
                              },
                            ),
                          ),
                        ),
                      ),
                    ),
                    0.height12,
                  ],
                ),
              ),
            ),
          )
        ],
      )
    );
  }
}