import 'package:adminrocket/core/custom/custom_svg.dart';
import 'package:adminrocket/core/util.dart';
import 'package:adminrocket/model/appt/appt.dart';
import 'package:adminrocket/model/car/car.dart';
import 'package:adminrocket/model/user/user.dart';
import 'package:adminrocket/model/service/service.dart';
import 'package:adminrocket/view/blocs/getter/getter_bloc.dart';
import 'package:adminrocket/view/blocs/service/service_bloc.dart';
import 'package:adminrocket/view/blocs/setting/setting_bloc.dart';
import 'package:adminrocket/view/widgets/buttons/btn_footer_fixed.dart';
import 'package:adminrocket/view/widgets/choose_custom/custom_radio.dart';
import 'package:adminrocket/view/widgets/choose_custom/custom_toggle.dart';
import 'package:adminrocket/view/widgets/overlays/show_alert.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:adminrocket/core/custom/custom_colors.dart';
import 'package:adminrocket/core/ext.dart';
import 'package:adminrocket/view/blocs/appointment/appointment_bloc.dart';
import 'package:adminrocket/view/widgets/content/content_row.dart';
import 'package:adminrocket/view/widgets/addition/dotted_line.dart';
import 'package:intl/intl.dart';
import 'package:uuid/uuid.dart';

@RoutePage()
class CheckoutPage extends StatefulWidget {
  final String note;
  final List<String> slotKeys;

  const CheckoutPage({
    super.key,
    required this.note,
    required this.slotKeys
  });

  @override
  State<CheckoutPage> createState() => _CheckoutPageState();
}

class _CheckoutPageState extends State<CheckoutPage> {
  final TextEditingController priceController = TextEditingController();
  final ValueNotifier<Map<String, dynamic>> isActive = ValueNotifier({
    'isRedeem': false,
    'isCompliment': false,
    'isNight': false,
    'complimentPrice': ''
  });

  @override
  void dispose() {
    priceController.dispose();
    isActive.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = context.read<AppointmentBloc>().state;
    final totalPoint = state.selectedServices
      .map((s) => s.point ?? 0)
      .fold(0, (total, p) => total + p);

    return BlocListener<AppointmentBloc, AppointmentState>(
      listener: (_, state) {
        switch (state.status) {
          case StatusNow.successCreate:
            final appt = state.appt!;

            context.read<GetterBloc>().add(
              GetterEvent.onEditPoint(
                point: (appt.redeem != 0) ? (appt.getPoint ?? 0) - 10 : appt.getPoint ?? 0,
                user: state.selectedUser!.copyWith(
                  phone: state.selectedUser!.phone!.replaceAll('-', '')
                )
            ));

            context.router.popUntilRoot();
            context.read<AppointmentBloc>().add(const AppointmentEvent.onResetStatus());
            break;

          default:
            break;
        }
      },
      child: SafeArea(
        child: Stack(
          children: [
            ScrollConfiguration(
              behavior: const ScrollBehavior().copyWith(overscroll: false),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: MediaQuery.of(context).size.width - 24,
                      padding: const EdgeInsets.all(12),
                      margin: const EdgeInsets.symmetric(horizontal: 12),
                      decoration: BoxDecoration(
                        color: CustomColors.semiWhite,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Column(  
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(  
                            'Detail Pemesanan',
                            style: TextStyle(  
                              fontSize: 14,
                              fontWeight: FontWeight.bold
                            ),
                          ),
                          0.height20,
                          ContentRow(
                            title: 'Kendaraan', 
                            content: "${state.selectedCar?.brand ?? ''} | ${state.selectedCar?.plate}", 
                            fwContent: FontWeight.normal, 
                            contentColor: CustomColors.darkGrey
                          ),
                          0.height12,
                          ContentRow(
                            title: 'Ukuran Kendaraan', 
                            content: state.selectedCar?.size ?? '', 
                            fwContent: FontWeight.normal, 
                            contentColor: CustomColors.darkGrey
                          ),
                          0.height12,
                          ContentRow(
                            title: 'Tanggal Booking', 
                            content: state.date != null 
                            ? DateFormat('dd MMMM yyyy', 'id_ID').format(state.date!) : '', 
                            fwContent: FontWeight.bold, 
                            contentColor: CustomColors.darkGrey
                          ),
                          0.height12,
                          ContentRow(
                            title: 'Jam Booking', 
                            content: buildTimeRange(widget.slotKeys), 
                            fwContent: FontWeight.bold, 
                            contentColor: CustomColors.darkGrey
                          ),
                          0.height12,
                          ...state.selectedServices.map((service) {
                            return Column(
                              children: [
                                ContentRow(
                                  title: service.name ?? '', 
                                  content: NumberFormat.decimalPattern('id').format(service.price?[state.selectedCar?.size?.toLowerCase()] ?? 0),
                                  fwContent: FontWeight.bold, 
                                  contentColor: CustomColors.darkGrey
                                ),
                                0.height12
                              ],
                            );
                          }),
                          0.height20,
                          const DottedLine(),
                          0.height20,
                          ContentRow(  
                            title: 'Poin yang diperoleh',
                            content: totalPoint.toString(),
                            fwContent: FontWeight.w600,
                            contentColor: CustomColors.darkGrey
                          ),
                          0.height12,
                          ValueListenableBuilder(
                            valueListenable: isActive,
                            builder: (_, val, child) => ContentRow(  
                              title: 'Poin yang digunakan',
                              content: val['isRedeem']! ? 10.toString() : 0.toString(),
                              fwContent: FontWeight.w600,
                              contentColor: CustomColors.darkGrey
                            ),
                          ),
                          0.height20,
                          const DottedLine(),
                          0.height20,
                          ContentRow(  
                            title: 'Notes',
                            content: (widget.note.trim().isEmpty) ? '---' : widget.note.trim(),
                            fwContent: FontWeight.normal,
                            contentColor: CustomColors.darkGrey
                          ),
                          0.height20,
                          const DottedLine(),
                          0.height20,
                          BlocSelector<AppointmentBloc, AppointmentState, Service?>(
                            selector: (state) => state.redeemService,
                            builder: (_, redeemService) => ContentRow(  
                              title: 'Total',
                              content: "Rp. ${NumberFormat.decimalPattern('id').format(
                                calculateTotalPrice(
                                  service: redeemService, 
                                  services: state.selectedServices, 
                                  carSize: state.selectedCar?.size
                              ))}",
                              fwContent: FontWeight.bold,
                              contentColor: Colors.black
                            ),
                          ),
                        ],
                      ),
                    ),
                    0.height12,
                    Container(  
                      height: 12,
                      width: MediaQuery.of(context).size.width,
                      color: const Color.fromRGBO(240, 243, 250, 1)
                    ),
                    ValueListenableBuilder(
                      valueListenable: isActive,
                      builder: (_, val, child) => BlocSelector<AppointmentBloc, AppointmentState, User?>(
                        selector: (state) => state.selectedUser,
                        builder: (_, user) => GestureDetector(
                          onTap: () {
                            if(user?.point == null || user!.point! < 10) {
                              showAlert(
                                context, 
                                title: 'Perhatian', 
                                content: 'Coin anda kurang dari 10'
                              );
                              
                              return;
                            } 
                            isActive.value = {
                              ...isActive.value,
                              'isRedeem': !val['isRedeem']
                            };
                            context.read<AppointmentBloc>().add(const AppointmentEvent.onSelectedRedeem(
                              service: null
                            ));
                          },
                          child: Padding(
                            padding: const EdgeInsets.all(12),
                            child: AnimatedContainer(
                              duration: const Duration(milliseconds: 300),
                              width: MediaQuery.of(context).size.width - 24,
                              height: val['isRedeem'] ? 200 : 60,
                              padding: const EdgeInsets.all(12),
                              child: SingleChildScrollView(
                                physics: const NeverScrollableScrollPhysics(),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(  
                                      children: [
                                        SvgPicture.asset(
                                          CustomSvg.coin,
                                          height: 28,
                                          width: 28,
                                        ),
                                        0.width16,
                                        Column(  
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Text(  
                                              user?.point?.toString() ?? 0.toString(),
                                              style: const TextStyle(
                                                fontWeight: FontWeight.bold,
                                                fontSize: 14
                                              )
                                            ),
                                            const Text(  
                                              '10 Poin = Gratis Cuci Body 1x',
                                              style: TextStyle(
                                                fontWeight: FontWeight.normal,
                                                fontSize: 12
                                              )
                                            ),
                                          ],
                                        ),
                                        const Spacer(flex: 1),
                                        ValueListenableBuilder(
                                          valueListenable: isActive,
                                          builder: (_, val, child) => CustomToggle(  
                                            id: '',
                                            selectedIds: const {},
                                            isActive: val['isRedeem'],
                                            onChange: (val) {
                                              if(user?.point == null || user!.point! < 10) {
                                                showAlert(
                                                  context, 
                                                  title: 'Perhatian', 
                                                  content: 'Coin anda kurang dari 10'
                                                );
                                                
                                                return;
                                              }
                                              isActive.value = {
                                                ...isActive.value,
                                                'isRedeem': val
                                              };
              
                                              context.read<AppointmentBloc>().add(const AppointmentEvent.onSelectedRedeem(
                                                service: null
                                              ));
                                            },
                                          ),
                                        )
                                      ],
                                    ),
                                    0.height12,
                                    const DottedLine(),
                                    0.height12,
                                    const Text(
                                      'Pilih layanan yang diredeem',
                                      style: TextStyle(  
                                        fontSize: 12,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.black
                                      )
                                    ),
                                    0.height8,
                                    ...state.selectedServices
                                    .where((service) => service.isRedeem == true)
                                    .map((service) {
                                      return Column(
                                        children: [
                                          GestureDetector(
                                            onTap: () {
                                              context.read<AppointmentBloc>().add(AppointmentEvent.onSelectedRedeem(
                                                service: service
                                              ));
                                            },
                                            child: Container(  
                                              height: 56,
                                              width: MediaQuery.of(context).size.width - 24,
                                              padding: const EdgeInsets.symmetric(horizontal: 12),
                                              decoration: BoxDecoration(
                                                borderRadius: BorderRadius.circular(8),
                                                border: Border.all(
                                                  color: Colors.black,
                                                  width: 1
                                                )
                                              ),
                                              child: Row(  
                                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                children: [
                                                  Text(  
                                                    service.name ?? '',
                                                    style: const TextStyle(  
                                                      color: Colors.black,
                                                      fontWeight: FontWeight.bold,
                                                      fontSize: 12
                                                    )
                                                  ),
                                                  BlocSelector<AppointmentBloc, AppointmentState, Service?>(
                                                    selector: (state) => state.redeemService,
                                                    builder: (_, val) => CustomRadio<Service>(  
                                                      id: service,
                                                      groupValue: val,
                                                      onChanged: (val) {
                                                        context.read<AppointmentBloc>().add(AppointmentEvent.onSelectedRedeem(
                                                          service: val
                                                        ));
                                                      },
                                                    ),
                                                  )
                                                ],
                                              )
                                            ),
                                          ),
                                          0.height12
                                        ],
                                      );
                                    }),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    Container(  
                      height: 12,
                      width: MediaQuery.of(context).size.width,
                      color: const Color.fromRGBO(240, 243, 250, 1)
                    ),
                    const SizedBox(height: 80)
                  ],
                )
              ),
            ),
            BlocSelector<AppointmentBloc, AppointmentState, StatusNow>(
              selector: (state) => state.status,
              builder: (_, status) => BlocSelector<AppointmentBloc, AppointmentState, Set<String>>(
                selector: (state) => state.blockedSlotKeys,
                builder: (_, blockedSlotKeys) => BlocSelector<AppointmentBloc, AppointmentState, Service?>(
                  selector: (state) => state.redeemService,
                  builder: (_, redeemService) => BlocSelector<AppointmentBloc, AppointmentState, int>(
                    selector: (state) => state.selectedIndex,
                    builder: (_, selectedIndex) => ValueListenableBuilder(
                      valueListenable: isActive,
                      builder: (_, val, child) => BtnFooterFixed(
                        text: 'Simpan',
                        textColor: Colors.white,
                        backgroundColor: !val['isRedeem']  
                        ? CustomColors.primaryColor 
                        : (redeemService != null ? CustomColors.primaryColor : CustomColors.grey),
                        onTap: status != StatusNow.loading && (!val['isRedeem'] || redeemService != null)
                        ? () async {
                          const uuid = Uuid();
                          final carUuid = uuid.v4();
                          final pointOld = state.selectedUser!.point!;
                          final point =  val['isRedeem'] ? totalPoint - 10 : totalPoint;
                          final appt = Appt(  
                            branchId: 'cbgIndraprasta',
                            user: state.selectedUser!.copyWith(  
                              point: pointOld + point,
                              id: state.selectedUser?.id ?? state.selectedUser!.phone!.replaceAll('-', '')
                            ),
                            slotKeys: widget.slotKeys,
                            services: state.selectedServices,
                            areas: [state.selectedArea!, ...getMatchedAreas(
                              selectedServices: state.selectedServices, 
                              categories: context.read<ServiceBloc>().state.categories, 
                              areas: context.read<ServiceBloc>().state.areas
                            )],
                            car: state.selectedCar!.id != null 
                            ? state.selectedCar : state.selectedCar!.copyWith(  
                              id: carUuid
                            ),
                            shift: state.time!.hour >= 18 ? 'Malam' : 'Pagi',
                            statusAppt: 'Dalam Process',
                            getPoint: totalPoint,
                            usedPoint: val['isRedeem'] ? 10 : 0,
                            paymentMethod: null,
                            redeem: redeemService?.price?[state.selectedCar?.size?.toLowerCase()] ?? 0,
                            compliment: int.tryParse(val['complimentPrice']) ?? 0,
                            totalPrice: calculateTotalPrice(
                              service: redeemService,
                              services: state.selectedServices, 
                              carSize: state.selectedCar?.size
                            ),
                            note: widget.note,
                          );
                    
                          if(selectedIndex == 1) {
                            context.read<GetterBloc>().add(GetterEvent.onAddProfile(
                              user: User(  
                                id: state.selectedUser!.phone,
                                name: state.selectedUser!.name,
                                phone: state.selectedUser!.phone!.replaceAll('-', ''),
                                point: 0
                              )
                            ));
                
                            context.read<SettingBloc>().add(SettingEvent.onAddCar(
                              phone: state.selectedUser!.phone!.replaceAll('-', ''),
                              car: Car(
                                id: carUuid,
                                brand: state.selectedCar!.brand,
                                plate: state.selectedCar!.plate,
                                color: state.selectedCar!.color,
                                size: state.selectedCar!.size
                              )
                            ));
                          }
                          
                          context.read<AppointmentBloc>().add(AppointmentEvent.onAddAppt(
                            appt: appt
                          ));
                        } : null,
                        child: status == StatusNow.loading ? const SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(
                            color: Colors.white
                          ),
                        ) : null
                      ),
                    ),
                  ),
                ),
              ),
            ) 
          ],
        )
      ),
    );
  }
}