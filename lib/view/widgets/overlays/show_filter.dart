import 'package:adminrocket/view/blocs/service/service_bloc.dart';
import 'package:adminrocket/view/widgets/overlays/show_calendar_range.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:adminrocket/core/custom/custom_colors.dart';
import 'package:adminrocket/core/ext.dart';
import 'package:adminrocket/view/blocs/filter/filter_bloc.dart';
import 'package:adminrocket/view/widgets/containers/container_filter_service.dart';
import 'package:adminrocket/view/widgets/containers/container_type_filter.dart';
import 'package:adminrocket/view/widgets/addition/dotted_line.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';

void showFilter(
  BuildContext context, {
    final bool useType = true
  }
) async  {
  final filterBloc = context.read<FilterBloc>();
  final serviceBloc = context.read<ServiceBloc>();

  await showGeneralDialog(
    context: context,
    barrierDismissible: true,
    barrierLabel: 'Dismiss',
    barrierColor: Colors.black.withValues(alpha: 0.15), 
    transitionDuration: const Duration(milliseconds: 200),
    pageBuilder: (_, __, ___) => BlocProvider.value(
      value: serviceBloc,
      child: BlocProvider.value(
        value: filterBloc,
        child: Center(
          child: Material(
            borderRadius: BorderRadius.circular(12),
            child: Container(
              width: MediaQuery.of(context).size.width - 48,
              height: MediaQuery.of(context).size.height - 200,
              decoration: BoxDecoration(  
                color: Colors.white,
                borderRadius: BorderRadius.circular(12)
              ),
              child: ScrollConfiguration(
                behavior: const ScrollBehavior().copyWith(overscroll: false),
                child: SingleChildScrollView(
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(  
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(  
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(  
                              'Filter',
                              style: TextStyle(  
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                                color: Colors.black,
                                decoration: TextDecoration.none,
                              )
                            ),
                            IconButton(  
                              icon: const Icon(Icons.close),
                              onPressed: () => Navigator.of(context, rootNavigator: true).pop(),
                              highlightColor: Colors.transparent,
                              splashColor: Colors.transparent,
                            )
                          ],
                        ),
                        0.height8,
                        Container(
                          height: 0.5,
                          color: CustomColors.grey
                        ),
                        0.height16,
                        Row(  
                          children: [
                            const Text(  
                              'Tanggal',
                              style: TextStyle(  
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                                color: Colors.black,
                                decoration: TextDecoration.none,
                              )
                            ),
                            0.width24,
                            Expanded(
                              child: BlocSelector<FilterBloc, FilterState, PickerDateRange?>(
                                selector: (state) => state.selectedDate,
                                builder: (_, selectedDate) => GestureDetector(
                                  onTap: () => showCalendarRange(
                                    context,
                                    onTap: (data) {
                                      context.read<FilterBloc>().add(FilterEvent.onSelectedDateChange(
                                        selectedDate: data['range']
                                      ));
                                      context.read<FilterBloc>().add(FilterEvent.onSelectedModeChange(
                                        mode: data['type']
                                      ));
                                    },
                                  ),
                                  child: Container(
                                    height: 34,
                                    padding: const EdgeInsets.symmetric(horizontal: 8),
                                    decoration: BoxDecoration(
                                      border: Border.all(  
                                        color: CustomColors.lightGrey,
                                        width: 1
                                      ),
                                      borderRadius: BorderRadius.circular(8)
                                    ),
                                    child: Row(
                                      crossAxisAlignment: CrossAxisAlignment.center,
                                      mainAxisAlignment: MainAxisAlignment.start,
                                      children: [
                                        Icon(
                                          Icons.calendar_today_rounded,
                                          color: selectedDate != null 
                                          ? CustomColors.primaryColor : CustomColors.darkGrey,
                                          size: 18,
                                        ),
                                        0.width12,
                                        if (selectedDate != null) Expanded(
                                          child: Text(
                                            "${DateFormat('d MMMM y', 'id_ID').format(selectedDate.startDate!)} - "
                                            "${DateFormat('d MMMM y', 'id_ID').format(selectedDate.endDate!)}",
                                            style: const TextStyle(
                                              fontSize: 12, 
                                              fontWeight: FontWeight.bold,
                                              color: CustomColors.primaryColor,
                                            ),
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            )
                          ],
                        ),
                        if(useType) 0.height16,
                        if(useType) const DottedLine(),
                        if(useType) 0.height16,
                        if(useType) const Text(  
                          'Jenis Transaksi',
                          style: TextStyle(  
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            color: Colors.black,
                            decoration: TextDecoration.none,
                          )
                        ),
                        if(useType) 0.height12,
                        if(useType) BlocSelector<FilterBloc, FilterState, String>(
                          selector: (state) => state.selectedType!,
                          builder: (_, type) => Wrap(  
                            spacing: 2,
                            runSpacing: 12,
                            children: [
                              ContainerTypeFilter(
                                menu: 'Semua',
                                type: type,
                                onSelected: (_) {
                                  filterBloc.add(const FilterEvent.onTypeChange(
                                    type: 'Semua'
                                  ));
                                },
                              ),
                              0.width4,
                              ContainerTypeFilter(
                                menu: 'Dalam Process',
                                type: type,
                                onSelected: (_) {
                                  filterBloc.add(const FilterEvent.onTypeChange(
                                    type: 'Dalam Process'
                                  ));
                                },
                              ),
                              0.width4,
                              ContainerTypeFilter(
                                menu: 'Berhasil',
                                type: type,
                                onSelected: (_) {
                                  filterBloc.add(const FilterEvent.onTypeChange(
                                    type: 'Berhasil'
                                  ));
                                },
                              ),
                              0.width4,
                              ContainerTypeFilter(
                                menu: 'Gagal',
                                type: type,
                                onSelected: (_) {
                                  filterBloc.add(const FilterEvent.onTypeChange(
                                    type: 'Gagal'
                                  ));
                                },
                              ),
                            ],
                          ),
                        ),
                        0.height16,
                        const DottedLine(),
                        0.height16,
                        const Text(  
                          'Layanan',
                          style: TextStyle(  
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            color: Colors.black,
                            decoration: TextDecoration.none,
                          )
                        ),
                        0.height12,
                        BlocSelector<FilterBloc, FilterState, Set<String>>(
                          selector: (state) => state.selectedServices!,
                          builder: (_, services) => Wrap(
                            spacing: 8,
                            runSpacing: 12,
                            children: serviceBloc.state.services.map((service) {
                              return ContainerFilterService(
                                menu: service.name!,
                                services: services,
                                onSelected: (_) {
                                  filterBloc.add(FilterEvent.onServiceChange(
                                    service: service.name
                                  ));
                                },
                              );
                            }).toList()
                          ),
                        )
                      ],
                    ),
                  ),
                ),
              )
            ),
          ),
        ),
      ),
    ),
  );
}