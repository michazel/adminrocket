import 'package:adminrocket/core/custom/custom_colors.dart';
import 'package:adminrocket/core/ext.dart';
import 'package:adminrocket/core/util.dart';
import 'package:adminrocket/view/blocs/finance/finance_bloc.dart';
import 'package:adminrocket/view/widgets/buttons/btn3_footer.dart';
import 'package:adminrocket/view/widgets/choose_custom/custom_dropdown.dart';
import 'package:adminrocket/view/widgets/overlays/show_calendar.dart';
import 'package:adminrocket/view/widgets/overlays/show_confirmation.dart';
import 'package:adminrocket/view/widgets/overlays/show_time.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

@RoutePage()
class DetailEditFinancePage extends StatefulWidget {
  final String type;

  const DetailEditFinancePage({
    super.key,
    required this.type,
  });

  @override
  State<DetailEditFinancePage> createState() => _DetailEditFinancePageState();
}

class _DetailEditFinancePageState extends State<DetailEditFinancePage> {
  final TextEditingController priceController = TextEditingController();
  final TextEditingController noteController = TextEditingController();
  final TextEditingController subCategoryController = TextEditingController();
  final TextEditingController subSourceController = TextEditingController();
  bool isEdit = false;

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
                        "${(isEdit ? "Edit" : "Detail")} ${widget.type}",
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
                                    onTap: isEdit ? () {
                                      showCalendar(
                                        context,
                                        onTap: (date) {
                                          context.read<FinanceBloc>().add(FinanceEvent.onDateChange(
                                            date: date
                                          ));
                                        },
                                      );
                                    } : null,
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
                                    onTap: isEdit ? () {
                                      showTime(
                                        context,
                                        onTap: (time) {
                                          context.read<FinanceBloc>().add(
                                            FinanceEvent.onTimeChange(time: time),
                                          );
                                        },
                                      );
                                    } : null,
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
                              readOnly: !isEdit,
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
                                onChanged: isEdit ? (val) {
                                  context.read<FinanceBloc>().add(FinanceEvent.onSourceChange(
                                    source: val.toString()
                                  ));
                                } : (val) {},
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
                                    readOnly: !isEdit,
                                    keyboardType: TextInputType.name,
                                  ),
                                ],
                              ) : const SizedBox.shrink()
                            ),
                            0.height20,
                            Text(  
                              'Kategori ${widget.type}',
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
                                onChanged: isEdit ? (val) {
                                  context.read<FinanceBloc>().add(FinanceEvent.onCategoryChange(
                                    category: val.toString()
                                  ));
                                } : (val) {},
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
                                    readOnly: !isEdit,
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
                              readOnly: !isEdit,
                              keyboardType: TextInputType.name,
                            ),
                            isEdit 
                            ? const SizedBox(height: 150 + 12) 
                            : const SizedBox(height: 90 + 12)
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
        Btn3Footer(  
          condition: isEdit,
          text1: 'Hapus',
          text2: 'Simpan Perubahan',
          text3: 'Edit',
          textColor1: Colors.white,
          textColor2: CustomColors.primaryColor,
          textColor3: CustomColors.primaryColor,
          backgroundColor1: CustomColors.primaryColor,
          backgroundColor2: Colors.white,
          backgroundColor3: Colors.white,
          borderColor2: CustomColors.primaryColor,
          borderColor3: CustomColors.primaryColor,
          onTap1: () {
            showConfirmation(
              context, 
              title: 'Perhatian', 
              content: 'Yakin ingin hapus?', 
              onYes: () {}
            );
          },
          onTap2: () {
            context.read<FinanceBloc>().add(FinanceEvent.onFinanceChange(
              price: int.tryParse(priceController.text.replaceAll('.', '')),
              subCategory: subCategoryController.text,
              subSource: subSourceController.text
            ));
            
            setState(() {
              isEdit = !isEdit;
            });
          },
          onTap3: () {
            setState(() {
              isEdit = !isEdit;
            });
          },
        )
      ],
    );
  }
}