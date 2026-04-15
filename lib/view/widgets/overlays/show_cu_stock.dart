import 'package:adminrocket/core/custom/custom_svg.dart';
import 'package:adminrocket/core/util.dart';
import 'package:adminrocket/model/stock/stock.dart';
import 'package:adminrocket/view/blocs/finance/finance_bloc.dart';
import 'package:adminrocket/view/blocs/stock/stock_bloc.dart';
import 'package:adminrocket/view/widgets/addition/dotted_line.dart';
import 'package:adminrocket/view/widgets/choose_custom/custom_radio.dart';
import 'package:adminrocket/view/widgets/overlays/show_alert.dart';
import 'package:adminrocket/view/widgets/overlays/show_success.dart';
import 'package:flutter/material.dart';
import 'package:adminrocket/core/custom/custom_colors.dart';
import 'package:adminrocket/core/ext.dart';
import 'package:adminrocket/view/widgets/buttons/btn.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';

void showCuStock(
  BuildContext context, {
    Stock? stock,
    bool isAdd = false,
  }) async {
  final stockBloc = context.read<StockBloc>();
  final financeBloc = context.read<FinanceBloc>();
  final TextEditingController nameController = TextEditingController(text: stock?.name ?? '');
  final TextEditingController quantityController = TextEditingController(text: stock?.qty?.toString() ?? '');
  final TextEditingController priceController = TextEditingController(text: stock?.price?.toString() ?? '');
  final TextEditingController unitController = TextEditingController(text: stock?.unit ?? '');
  final ValueNotifier<Map<String, dynamic>> formData = ValueNotifier({
    'name': stock?.name ?? '',
    'price': stock?.price?.toString() ?? '',
    'qty': stock?.qty?.toString() ?? '',
    'type': stock?.type ?? '',
    'unit': stock?.unit ?? '',
  });

  await showGeneralDialog(
    context: context,
    barrierDismissible: true,
    barrierLabel: 'Dismiss',
    barrierColor: Colors.black.withValues(alpha: 0.15), 
    transitionDuration: const Duration(milliseconds: 200),
    pageBuilder: (_, __, ___) => BlocProvider.value(
      value: financeBloc,
      child: BlocProvider.value(
        value: stockBloc,
        child: BlocListener<StockBloc, StockState>(
          listener: (_, state) {
            switch (state.status) {
              case StatusNow.successEdit:
              case StatusNow.successCreate:
                showSuccess(context, content: state.message);
                Navigator.of(context, rootNavigator: true).pop();
                break;
              
              case StatusNow.failure:
                showAlert(context, title: 'Perhatian', content: state.message);
                context.read<StockBloc>().add(const StockEvent.onResetStatus());
                break;
      
              default:
                break;
            }
          },
          child: Center(
            child: Container(
              width: MediaQuery.of(context).size.width - 48,
              decoration: BoxDecoration(  
                color: Colors.white,
                borderRadius: BorderRadius.circular(12)
              ),
              child: Padding(  
                padding: const EdgeInsets.all(24),
                child: Column(  
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(  
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(  
                          isAdd ? 'Tambah Stock' : 'Edit Stock',
                          style: const TextStyle(  
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                            color: Colors.black,
                            decoration: TextDecoration.none,
                            fontFamily: 'Inter'
                          )
                        ),
                        GestureDetector(
                          onTap: () {
                            Navigator.of(context, rootNavigator: true).pop();
                          },
                          child: SvgPicture.asset(
                            CustomSvg.cancel,
                            height: 22,
                            width: 22,
                          )
                        )
                      ],
                    ),
                    0.height16,
                    Container(  
                      width: MediaQuery.of(context).size.width - 48 - 48,
                      height: 1,
                      color: CustomColors.grey,
                    ),
                    0.height24,
                    const Text(  
                      'Nama bahan & barang',
                      style: TextStyle(  
                        fontSize: 12,
                        color: Colors.black,
                        fontWeight: FontWeight.normal,
                        decoration: TextDecoration.none,
                        fontFamily: 'Inter'
                      )
                    ),
                    0.height8,
                    Row(
                      children: [
                        ValueListenableBuilder(
                          valueListenable: formData,
                          builder: (_, val, child) => Container(  
                            height: 35,
                            width: 35,
                            decoration: BoxDecoration(  
                              color: (val['type'] as String).isEmpty 
                              ? const Color.fromRGBO(229, 231, 235, 1) 
                              : val['type'] == 'Supplies' 
                              ? const Color.fromRGBO(59, 130, 246, 0.2) 
                              : const Color.fromRGBO(245, 158, 11, 0.2),
                              shape: BoxShape.circle
                            ),
                            child: Center(  
                              child: Text(  
                                (val['name'] as String).isNotEmpty ? getInitials(val['name']) : '-',
                                style: TextStyle(  
                                  color: (val['type'] as String).isEmpty
                                  ? Colors.black 
                                  : val['type'] == 'Supplies' 
                                  ? const Color.fromRGBO(59, 130, 246, 1) 
                                  : const Color.fromRGBO(245, 158, 11, 1),
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  fontFamily: 'Inter',
                                  decoration: TextDecoration.none
                                )
                              )
                            )
                          ),
                        ),
                        0.width8,
                        Expanded(
                          child: Material(
                            color: Colors.transparent,
                            child: TextField(
                              controller: nameController,
                              decoration: const InputDecoration(
                                isDense: true,
                                hintText: 'Sabun Hidrolik',
                                hintStyle: TextStyle(  
                                  color: CustomColors.grey,
                                  fontSize: 12
                                ),
                                contentPadding: EdgeInsets.symmetric(vertical: 8, horizontal: 16)
                              ),
                              keyboardType: TextInputType.name,
                              onChanged: (val) {
                                formData.value = {
                                  ...formData.value,
                                  'name': val.trim()
                                };
                              },
                            ),
                          ),
                        ),
                      ],
                    ),
                    0.height12,
                    const Text(  
                      'Jumlah stock',
                      style: TextStyle(  
                        fontSize: 12,
                        color: Colors.black,
                        fontWeight: FontWeight.normal,
                        decoration: TextDecoration.none,
                        fontFamily: 'Inter'
                      )
                    ),
                    0.height8,
                    Material(
                      color: Colors.transparent,
                      child: TextField(
                        controller: quantityController,
                        onChanged: (val) {
                          formData.value = {
                            ...formData.value,
                            'qty': val.trim()
                          };
                        },
                        decoration: const InputDecoration(
                          isDense: true,
                          hintText: '10',
                          hintStyle: TextStyle(  
                            color: CustomColors.grey,
                            fontSize: 12
                          ),
                          contentPadding: EdgeInsets.symmetric(vertical: 8, horizontal: 16)
                        ),
                        keyboardType: TextInputType.number,
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                          formatUang()
                        ],
                      ),
                    ),
                    0.height12,
                    Row(  
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        SizedBox(
                          width: (MediaQuery.of(context).size.width - 48 - 48 - 8) / 2,
                          child: const Text(  
                            'Harga',
                            style: TextStyle(  
                              fontSize: 12,
                              fontWeight: FontWeight.normal,
                              color: Colors.black,
                              decoration: TextDecoration.none,
                              fontFamily: 'Inter'
                            )
                          ),
                        ),
                        SizedBox(
                          width: (MediaQuery.of(context).size.width - 48 - 48 - 8) / 2,
                          child: const Text(  
                            'Satuan',
                            style: TextStyle(  
                              fontSize: 12,
                              fontWeight: FontWeight.normal,
                              color: Colors.black,
                              decoration: TextDecoration.none,
                              fontFamily: 'Inter'
                            )
                          ),
                        ),
                      ]
                    ),
                    0.height8,
                    Row(  
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [ 
                        Material(
                          color: Colors.transparent,
                          child: SizedBox(
                            width: (MediaQuery.of(context).size.width - 48 - 48 - 8) / 2,
                            height: 34,
                            child: ValueListenableBuilder(
                              valueListenable: formData,
                              builder: (_, val, child) => TextField(
                                controller: priceController,
                                onChanged: (val) {
                                  formData.value = {
                                    ...formData.value,
                                    'price': val.trim()
                                  };
                                },
                                decoration: InputDecoration(
                                  prefixIcon: Padding(
                                    padding: const EdgeInsets.symmetric(vertical: 8),
                                    child: SvgPicture.asset(
                                      (val['price'] as String).isNotEmpty ?
                                      CustomSvg.moneyActive
                                      : CustomSvg.money,
                                    ),
                                  ),
                                  isDense: true,
                                  contentPadding: const EdgeInsets.only(top: 2, bottom: 2, right: 12),
                                  hint: const Text(
                                    '50.000',
                                    style: TextStyle(  
                                      fontSize: 12,
                                      color: Colors.grey,
                                    )
                                  ),
                                ),
                                keyboardType: TextInputType.number,
                                inputFormatters: [
                                  FilteringTextInputFormatter.digitsOnly,
                                  formatUang()
                                ],
                                style: const TextStyle(
                                  fontSize: 12,
                                  color: Colors.black,
                                ),
                                readOnly: !isAdd ? true : false,
                              ),
                            ),
                          ),
                        ),
                        Material(
                          color: Colors.transparent,
                          child: SizedBox(
                            width: (MediaQuery.of(context).size.width - 48 - 48 - 8) / 2,
                            height: 34,
                            child: TextField(
                              controller: unitController,
                              onChanged: (val) {
                                formData.value = {
                                  ...formData.value,
                                  'unit': val.trim()
                                };
                              },
                              decoration: const InputDecoration(
                                isDense: true,
                                hint: Text(
                                  'Pcs',
                                  style: TextStyle(  
                                    fontSize: 12,
                                    color: Colors.grey,
                                  )
                                ),
                              ),
                              keyboardType: TextInputType.name,
                              style: const TextStyle(
                                fontSize: 12,
                                color: Colors.black,
                              ),
                              
                            ),
                          ),
                        ),
                      ],
                    ),
                    0.height12,
                    const Text(  
                      'Tipe stock',
                      style: TextStyle(  
                        fontSize: 12,
                        color: Colors.black,
                        fontWeight: FontWeight.normal,
                        decoration: TextDecoration.none
                      )
                    ),
                    0.height8,
                    Row(  
                      children: [
                        GestureDetector(
                          onTap: () {
                            formData.value = {
                              ...formData.value,
                              'type': 'Supplies'
                            };
                          },
                          child: Container(  
                            width: (MediaQuery.of(context).size.width - 48 - 48 - 8) / 2,
                            color: Colors.transparent,
                            child: Row(  
                              children: [
                                ValueListenableBuilder(
                                  valueListenable: formData,
                                  builder: (_, val, child) => CustomRadio(
                                    id: 'Supplies', 
                                    groupValue: val['type'] as String, 
                                    onChanged: (val) {
                                      formData.value = {
                                        ...formData.value,
                                        'type': val
                                      };
                                    }
                                  ),
                                ),
                                0.width20,
                                const Text(  
                                  'Bahan',
                                  style: TextStyle(  
                                    fontSize: 12,
                                    fontWeight: FontWeight.normal,
                                    color: Colors.black,
                                    decoration: TextDecoration.none
                                  )
                                ),
                              ],
                            )
                          ),
                        ),
                        const Spacer(flex: 1),
                        GestureDetector(
                          onTap: () {
                            formData.value = {
                              ...formData.value,
                              'type': 'Goods'
                            };
                          },
                          child: Container(  
                            width: (MediaQuery.of(context).size.width - 48 - 48 - 8) / 2,
                            color: Colors.transparent,
                            child: Row(  
                              children: [
                                ValueListenableBuilder(
                                  valueListenable: formData,
                                  builder: (_, val, child) => CustomRadio(
                                    id: 'Goods', 
                                    groupValue: val['type'] as String, 
                                    onChanged: (val) {
                                      formData.value = {
                                        ...formData.value,
                                        'type': val
                                      };
                                    }
                                  ),
                                ),
                                0.width20,
                                const Text(  
                                  'Barang',
                                  style: TextStyle(  
                                    fontSize: 12,
                                    fontWeight: FontWeight.normal,
                                    color: Colors.black,
                                    decoration: TextDecoration.none
                                  )
                                ),
                              ],
                            )
                          ),
                        ),
                      ],
                    ),
                    0.height32,
                    const DottedLine(),
                    0.height20,
                    Row(  
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Btn(  
                          width: (MediaQuery.of(context).size.width - 48 - 48 - 8) / 2,
                          colorBtn: CustomColors.primaryColor,
                          text: 'Batal',
                          textColor: Colors.white,
                          fontSize: 12,
                          borderRadius: BorderRadius.circular(12),
                          onTap: () => Navigator.of(context, rootNavigator: true).pop()
                        ),
                        BlocSelector<StockBloc, StockState, StatusNow>(
                          selector: (state) => state.status,
                          builder: (_, status) => ValueListenableBuilder(
                            valueListenable: formData,
                            builder: (_, val, child) => Btn(  
                              width: (MediaQuery.of(context).size.width - 48 - 48 - 8) / 2,
                              colorBtn: Colors.white,
                              text: 'Simpan',
                              textColor: CustomColors.primaryColor,
                              fontSize: 12,
                              borderRadius: BorderRadius.circular(12),
                              borderBtn: Border.all(
                                color: CustomColors.primaryColor,
                                width: 1
                              ),
                              onTap: status != StatusNow.loading && val['name'] != null 
                              && val['price'] != null && val['qty'] != null && val['type'] != null
                              && val['unit'] != null ? () {
                                final stockData = Stock(  
                                  id: stock?.id,
                                  name: val['name'],
                                  price: int.tryParse((val['price'] as String).replaceAll('.', '')),
                                  qty: int.tryParse((val['qty'] as String).replaceAll('.', '')),
                                  type: val['type'],
                                  unit: val['unit']
                                );
                                
                                stockBloc.add(isAdd ? StockEvent.onAddStock(
                                  stock: stockData
                                ) : StockEvent.onEditStock(
                                  stock: stockData
                                ));
                              } : () {
                                showAlert(
                                  context, 
                                  title: 'Perhatian', 
                                  content: 'Mohon untuk bisa mengisi form yang telah disediakan'
                                );
                              },
                              child: status == StatusNow.loading ? const SizedBox(
                                height: 20,
                                width: 20,
                                child: CircularProgressIndicator(
                                  color: CustomColors.primaryColor
                                ),
                              ) : null
                            ),
                          ),
                        )
                      ]
                    )
                  ],
                )
              )
            ),
          ),
        ),
      ),
    ),
  ).then((_) {
    Future.delayed(const Duration(milliseconds: 300), () {
      nameController.dispose();
      quantityController.dispose();
      priceController.dispose();
      unitController.dispose();
    });
    stockBloc.add(const StockEvent.onResetStatus());
  });
}