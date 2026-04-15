import 'package:adminrocket/core/app_route/app_route.gr.dart';
import 'package:adminrocket/core/custom/custom_colors.dart';
import 'package:adminrocket/core/custom/custom_svg.dart';
import 'package:adminrocket/core/ext.dart';
import 'package:adminrocket/core/util.dart';
import 'package:adminrocket/model/appt/appt.dart';
import 'package:adminrocket/model/car/car.dart';
import 'package:adminrocket/model/shop/shop.dart';
import 'package:adminrocket/model/user/user.dart';
import 'package:adminrocket/view/blocs/appointment/appointment_bloc.dart';
import 'package:adminrocket/view/blocs/filter/filter_bloc.dart';
import 'package:adminrocket/view/blocs/setting/setting_bloc.dart';
import 'package:adminrocket/view/widgets/buttons/btn.dart';
import 'package:adminrocket/view/widgets/containers/container_profile_car.dart';
import 'package:adminrocket/view/widgets/containers/container_transaction.dart';
import 'package:adminrocket/view/widgets/overlays/show_alert.dart';
import 'package:adminrocket/view/widgets/overlays/show_confirmation.dart';
import 'package:auto_route/auto_route.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';

@RoutePage()
class DetailCustomerPage extends StatelessWidget {
  final User user;
  final List<Car> cars;

  const DetailCustomerPage({
    super.key,
    required this.user,
    required this.cars,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(  
      child: ScrollConfiguration(
        behavior: const ScrollBehavior().copyWith(overscroll: false),
        child: SingleChildScrollView(
          child: Column(  
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              0.height16,
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 12),
                child: Text(  
                  'Nama Lengkap',
                  style: TextStyle(  
                    fontSize: 14,
                    color: Colors.black,
                    fontWeight: FontWeight.bold
                  )
                ),
              ),
              0.height8,
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: Row(  
                  children: [
                    Container(  
                      height: 44,
                      width: 44,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: user.pictureUrl == null 
                          ? CustomColors.grey : Colors.transparent,
                      ),
                      child: user.pictureUrl == null ? const Icon(
                        Icons.person,
                        size: 30,
                        color: Colors.white,
                      ) : ClipOval(
                        child: CachedNetworkImage(
                          imageUrl: user.pictureUrl ?? '',
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    0.width8,
                    Container(  
                      height: 44,
                      width: MediaQuery.of(context).size.width - 24 - 44 - 8,
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      decoration: BoxDecoration(
                        color: const Color.fromRGBO(243, 243, 243, 1),
                        borderRadius: BorderRadius.circular(8)
                      ),
                      child: Align(
                        alignment: Alignment.centerLeft,
                        child: Text(  
                          user.name ?? '',
                          style: const TextStyle(  
                            color: Colors.black,
                            fontSize: 12,
                            fontWeight: FontWeight.normal
                          )
                        )
                      ),
                    ),
                  ],
                ),
              ),
              0.height20,
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 12),
                child: Text(  
                  'Nomor Telepon',
                  style: TextStyle(  
                    fontSize: 14,
                    color: Colors.black,
                    fontWeight: FontWeight.bold
                  )
                ),
              ),
              0.height8,
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: Container(  
                  height: 44,
                  width: MediaQuery.of(context).size.width - 24,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  decoration: BoxDecoration(
                    color: const Color.fromRGBO(243, 243, 243, 1),
                    borderRadius: BorderRadius.circular(8)
                  ),
                  child: Row(
                    children: [
                      SvgPicture.asset(
                        CustomSvg.phoneActive,
                        height: 22,
                        width: 22,
                      ),
                      0.width12,
                      Text(  
                        (user.phone != null) ? formatPhoneNumber(user.phone!) : '',
                        style: const TextStyle(  
                          color: Colors.black,
                          fontSize: 12,
                          fontWeight: FontWeight.normal
                        )
                      ),
                    ],
                  ),
                ),
              ),
              0.height20,
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 12),
                child: Text(  
                  'e-mail',
                  style: TextStyle(  
                    fontSize: 14,
                    color: Colors.black,
                    fontWeight: FontWeight.bold
                  )
                ),
              ),
              0.height8,
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: Container(  
                  height: 44,
                  width: MediaQuery.of(context).size.width - 24,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  decoration: BoxDecoration(
                    color: const Color.fromRGBO(243, 243, 243, 1),
                    borderRadius: BorderRadius.circular(8)
                  ),
                  child: Row(
                    children: [
                      SvgPicture.asset(
                        CustomSvg.emailActive,
                        height: 22,
                        width: 22,
                      ),
                      0.width12,
                      Text(  
                        user.email ?? '',
                        style: const TextStyle(  
                          color: Colors.black,
                          fontSize: 12,
                          fontWeight: FontWeight.normal
                        )
                      ),
                    ],
                  ),
                ),
              ),
              0.height20,
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 12),
                child: Text(  
                  'Total Point',
                  style: TextStyle(  
                    fontSize: 14,
                    color: Colors.black,
                    fontWeight: FontWeight.bold
                  )
                ),
              ),
              0.height8,
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: Container(  
                  height: 44,
                  width: MediaQuery.of(context).size.width - 24,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  decoration: BoxDecoration(
                    color: const Color.fromRGBO(243, 243, 243, 1),
                    borderRadius: BorderRadius.circular(8)
                  ),
                  child: Row(
                    children: [
                      SvgPicture.asset(
                        CustomSvg.coin,
                        height: 22,
                        width: 22,
                      ),
                      0.width12,
                      Text(  
                        user.point?.toString() ?? '0',
                        style: const TextStyle(  
                          color: Colors.black,
                          fontSize: 12,
                          fontWeight: FontWeight.normal
                        )
                      ),
                    ],
                  ),
                ),
              ),
              0.height20,
              Padding(  
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: Btn(  
                  onTap: () {
                    showConfirmation(
                      context, 
                      title: 'Perhatian', 
                      content: 'Yakin ingin transfer data ${user.name}?', 
                      onYes: () {
                        showAlert(
                          context, 
                          title: 'Belum ada fungsinya', 
                          content: '-'
                        );
                      }
                    );
                  },
                  width: MediaQuery.of(context).size.width - 24,
                  colorBtn: CustomColors.primaryColor,
                  textColor: Colors.white,
                  text: 'Transfer Data',
                  icon: CustomSvg.sparkle,
                  iconColor: Colors.white,
                  fontSize: 16,
                  iconSize: 20,
                  borderRadius: BorderRadius.circular(8),
                )
              ),
              0.height24,
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 12),
                child: Text(  
                  'Daftar Kendaraan',
                  style: TextStyle(  
                    fontSize: 16,
                    color: Colors.black,
                    fontWeight: FontWeight.bold
                  )
                ),
              ),
              0.height16,
              ScrollConfiguration(
                behavior: const ScrollBehavior().copyWith(overscroll: false),
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,  
                  child: Row(  
                    children: [
                      0.width4,
                      ...cars.map((car) {
                        return ContainerProfileCar(  
                          car: car
                        );
                      }),
                      0.width12,
                    ],
                  )
                ),
              ),
              0.height24,
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: Container(  
                  padding: const EdgeInsets.all(12),
                  width: MediaQuery.of(context).size.width - 24,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.2),
                        blurRadius: 3,
                        offset: const Offset(0, 0),
                      ),
                    ],
                  ),
                  child: Column(  
                    children: [
                      Row(  
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(  
                            'Riwayat Transaksi',
                            style: TextStyle(  
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Colors.black
                            ),
                          ),
                          Btn(
                            width: 100,
                            height: 40,
                            colorBtn: Colors.white,
                            borderBtn: Border.all(  
                              color: CustomColors.primaryColor,
                              width: 1
                            ),
                            borderRadius: BorderRadius.circular(20),
                            textColor: CustomColors.primaryColor,
                            onTap: () {
                              context.pushRoute(TransactionHistoryRoute(
                                userId: user.id!
                              )).whenComplete(() {
                                if(context.mounted) context.read<FilterBloc>().add(const FilterEvent.onReset());
                              });
                            }, 
                            text: 'Lihat semua',
                          )
                        ],
                      ),
                      0.height20,
                      BlocSelector<SettingBloc, SettingState, Shop?>(
                        selector: (state) => state.shop,
                        builder: (_, shop) => BlocSelector<AppointmentBloc, AppointmentState, List<Appt>>(
                          selector: (state) => state.appts,
                          builder: (_, appts) {
                            return Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: appts
                                .where((a) => a.user?.id == user.id)
                                .take(3)
                                .map((entry) {
                                return Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    0.height4,
                                    Padding(
                                      padding: const EdgeInsets.only(bottom: 12),
                                      child: ContainerTransaction(
                                        appt: entry,
                                        shop: shop ?? const Shop()
                                      ),
                                    ),
                                  ],
                                );
                              }).toList(),
                            );
                          },
                        ),
                      )
                    ],
                  )
                ),
              ), 
              0.height12
            ],
          ),
        ),
      ),
    );
  }
}