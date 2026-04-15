import 'package:adminrocket/core/custom/custom_colors.dart';
import 'package:adminrocket/core/ext.dart';
import 'package:adminrocket/core/util.dart';
import 'package:adminrocket/view/blocs/finance/finance_bloc.dart';
import 'package:adminrocket/view/widgets/buttons/btn2_footer.dart';
import 'package:adminrocket/view/widgets/choose_custom/custom_dropdown.dart';
import 'package:adminrocket/view/widgets/overlays/show_calendar.dart';
import 'package:adminrocket/view/widgets/overlays/show_time.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

@RoutePage()
class AddFinancePage extends StatefulWidget {
  final String type;

  const AddFinancePage({
    super.key,
    required this.type
  });

  @override
  State<AddFinancePage> createState() => _AddFinancePageState();
}

class _AddFinancePageState extends State<AddFinancePage> {
  final TextEditingController priceController = TextEditingController();
  final TextEditingController noteController = TextEditingController();
  final TextEditingController subCategoryController = TextEditingController();
  final TextEditingController subSourceController = TextEditingController();

  @override
  void dispose() {
    priceController.dispose();
    noteController.dispose();
    subCategoryController.dispose();
    subSourceController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        SafeArea(
          child: Column(  
            children: [
              Container(  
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
                    Center(
                      child: Text(  
                        'Tambah ${widget.type}',
                        style: const TextStyle(  
                          fontWeight: FontWeight.bold,
                          fontSize: 20
                        )
                      ),
                    ),
                    const Spacer(flex: 1),
                    const SizedBox(width: 48)
                  ]
                )
              ),
              Expanded(
                child: SafeArea(  
                  child: ScrollConfiguration(
                    behavior: const ScrollBehavior().copyWith(overscroll: false),
                    child: SingleChildScrollView(
                      child: Padding(  
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        child: Column(  
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            0.height16,
                            Row(  
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                SizedBox(
                                  width: (MediaQuery.of(context).size.width - 24 - 8) / 2,
                                  child: const Text(  
                                    'Tanggal',
                                    style: TextStyle(  
                                      fontSize: 12,
                                      fontWeight: FontWeight.normal
                                    )
                                  ),
                                ),
                                SizedBox(
                                  width: (MediaQuery.of(context).size.width - 24 - 8) / 2,
                                  child: const Text(  
                                    'Waktu',
                                    style: TextStyle(  
                                      fontSize: 12,
                                      fontWeight: FontWeight.normal
                                    )
                                  ),
                                ),
                              ]
                            ),
                            0.height8,
                            Row(  
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                BlocSelector<FinanceBloc, FinanceState, DateTime?>(
                                  selector: (state) => state.date,
                                  builder: (_, date) => GestureDetector(
                                    onTap: () {
                                      showCalendar(
                                        context,
                                        onTap: (date) {
                                          context.read<FinanceBloc>().add(FinanceEvent.onDateChange(
                                            date: date
                                          ));
                                        },
                                      );
                                    },
                                    child: Container(  
                                      width: (MediaQuery.of(context).size.width - 24 - 8) / 2,
                                      height: 34,
                                      decoration: BoxDecoration(  
                                        borderRadius: BorderRadius.circular(8),
                                        border: Border.all(
                                          color: CustomColors.darkGrey,
                                          width: 0.5
                                        )
                                      ),
                                      child: Row(
                                        crossAxisAlignment: CrossAxisAlignment.center,
                                        children: [
                                          0.width12,
                                          Icon(
                                            Icons.calendar_today_rounded,
                                            color: date != null 
                                            ? CustomColors.primaryColor : CustomColors.darkGrey,
                                            size: 18,
                                          ),
                                          0.width12,
                                          Text(  
                                            date != null ? DateFormat('dd/MM/yyyy').format(date) : 'DD / MM / YY'
                                          ),
                                        ],
                                      )
                                    ),
                                  ),
                                ),
                                BlocBuilder<FinanceBloc, FinanceState>(
                                  builder: (_, state) => GestureDetector(
                                    onTap: () {
                                      showTime(
                                        context,
                                        onTap: (time) {
                                          context.read<FinanceBloc>().add(
                                            FinanceEvent.onTimeChange(time: time),
                                          );
                                        },
                                      );
                                    },
                                    child: Container(  
                                      width: (MediaQuery.of(context).size.width - 24 - 8) / 2,
                                      height: 34,
                                      decoration: BoxDecoration(  
                                        borderRadius: BorderRadius.circular(8),
                                        border: Border.all(
                                          color: CustomColors.darkGrey,
                                          width: 0.5
                                        )
                                      ),
                                      child: Row(
                                        crossAxisAlignment: CrossAxisAlignment.center,
                                        children: [
                                          0.width12,
                                          Icon(
                                            Icons.query_builder_rounded,
                                            color: state.time != null 
                                            ? CustomColors.primaryColor : CustomColors.darkGrey,
                                            size: 18,
                                          ),
                                          0.width12,
                                          Text(  
                                            state.time != null ? DateFormat('HH:mm').format(state.time!) : '-'
                                          ),
                                        ],
                                      )
                                    ),
                                  ),
                                )
                              ],
                            ),
                            0.height20,
                            Text(  
                              'Nominal ${widget.type}',
                              style: const TextStyle(  
                                fontSize: 12,
                                fontWeight: FontWeight.normal
                              )
                            ),
                            0.height8,
                            TextField(
                              controller: priceController,
                              decoration: const InputDecoration(
                                isDense: true,
                                hintText: 'Rp --',
                                hintStyle: TextStyle(  
                                  color: CustomColors.grey,
                                  fontSize: 12
                                ),
                                fillColor: Colors.white
                              ),
                              keyboardType: TextInputType.number,
                              inputFormatters: [
                                FilteringTextInputFormatter.digitsOnly,
                                formatUang()
                              ],
                            ),
                            0.height20,
                            Text(  
                              'Sumber ${widget.type}',
                              style: const TextStyle(  
                                fontSize: 12,
                                fontWeight: FontWeight.normal
                              )
                            ),
                            0.height8,
                            BlocSelector<FinanceBloc, FinanceState, String?>(
                              selector: (state) => state.selectedSource,
                              builder: (_, source) => CustomDropdown(
                                selectedItem: source,
                                onChanged: (val) {
                                  context.read<FinanceBloc>().add(FinanceEvent.onSourceChange(
                                    source: val
                                  ));
                                },
                                hint: 'Pilih Sumber',
                                itemLabel: (val) => val,
                                items: const [
                                  'Cash (Tunai)', 
                                  'M-Banking', 
                                  'Transfer Bank',
                                  'Debit',
                                  'Kredit',
                                  'Lainnya'
                                ]
                              ),
                            ),
                            BlocSelector<FinanceBloc, FinanceState, String?>(  
                              selector: (state) => state.selectedSource,
                              builder: (_, source) => source == 'Lainnya' ? Column(  
                                children: [
                                  0.height8,
                                  TextField(
                                    controller: subSourceController,
                                    decoration: const InputDecoration(
                                      isDense: true,
                                      hintText: 'Masukan Sumber',
                                      hintStyle: TextStyle(  
                                        color: CustomColors.grey,
                                        fontSize: 12
                                      ),
                                      fillColor: Colors.white
                                    ),
                                    keyboardType: TextInputType.name,
                                  ),
                                ],
                              ) : const SizedBox.shrink()
                            ),
                            0.height20,
                            Text(  
                              'Kategory ${widget.type}',
                              style: const TextStyle(  
                                fontSize: 12,
                                fontWeight: FontWeight.normal
                              )
                            ),
                            0.height8,
                            BlocSelector<FinanceBloc, FinanceState, String?>(
                              selector: (state) => state.selectedCategory,
                              builder: (_, category) => CustomDropdown(
                                selectedItem: category,
                                onChanged: (val) {
                                  context.read<FinanceBloc>().add(FinanceEvent.onCategoryChange(
                                    category: val
                                  ));
                                },
                                hint: 'Pilih Kategori ${widget.type}',
                                itemLabel: (val) => val,
                                items: widget.type == 'Pemasukan' ? [
                                  'Penjualan Layanan', 
                                  'Penjualan Produk', 
                                  'Hibah / Donasi',
                                  'Piutang Dibayar',
                                  'Lainnya'
                                ] : [
                                  'Operasional Harian',
                                  'Gaji Karyawan',
                                  'Pembelian Bahan',
                                  'Perawatan & Perbaikan',
                                  'Marketing & Iklan',
                                  'Biaya Sewa',
                                  'Pajak & Administrasi',
                                  'Lainnya'
                                ]
                              ),
                            ),
                            BlocSelector<FinanceBloc, FinanceState, String?>(  
                              selector: (state) => state.selectedCategory,
                              builder: (_, category) => category == 'Lainnya' ? Column(  
                                children: [
                                  0.height8,
                                  TextField(
                                    controller: subCategoryController,
                                    decoration: const InputDecoration(
                                      isDense: true,
                                      hintText: 'Masukan Kategory',
                                      hintStyle: TextStyle(  
                                        color: CustomColors.grey,
                                        fontSize: 12
                                      ),
                                      fillColor: Colors.white
                                    ),
                                    keyboardType: TextInputType.name,
                                  ),
                                ],
                              ) : const SizedBox.shrink()
                            ),
                            0.height20,
                            const Text(  
                              'Note',
                              style: TextStyle(  
                                fontSize: 12,
                                fontWeight: FontWeight.normal
                              )
                            ),
                            0.height8,
                            TextField(
                              controller: noteController,
                              decoration: const InputDecoration(
                                isDense: true,
                                hintText: 'Catatan',
                                hintStyle: TextStyle(  
                                  color: CustomColors.grey,
                                  fontSize: 12
                                ),
                                fillColor: Colors.white
                              ),
                              keyboardType: TextInputType.name,
                            ),
                            const SizedBox(height: 150 + 12)
                          ],
                        )
                      ),
                    ),
                  ),
                ),
              )
            ],
          ),
        ),
        Btn2Footer(  
          text1: 'Tambah ${widget.type}',
          text2: 'Batal',
          backgroundColor1: widget.type == 'Pemasukan'
          ? CustomColors.green
          : const Color.fromRGBO(186, 22, 22, 1),
          backgroundColor2: Colors.white,
          borderColor2: CustomColors.grey,
          textColor1: Colors.white,
          textColor2: CustomColors.grey,
          onTap1: () {
            context.read<FinanceBloc>().add(FinanceEvent.onFinanceChange(
              price: int.tryParse(priceController.text.replaceAll('.', '')),
              subCategory: subCategoryController.text,
              subSource: subSourceController.text
            ));
          },
          onTap2: () {
            
          },
        ),
      ],
    );
  }
}