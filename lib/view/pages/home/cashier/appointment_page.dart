import 'dart:math';

import 'package:adminrocket/core/custom/custom_svg.dart';
import 'package:adminrocket/core/util.dart';
import 'package:adminrocket/model/area/area.dart';
import 'package:adminrocket/model/car/car.dart';
import 'package:adminrocket/model/category_service/category_service.dart';
import 'package:adminrocket/model/service/service.dart';
import 'package:adminrocket/model/user/user.dart';
import 'package:adminrocket/view/blocs/getter/getter_bloc.dart';
import 'package:adminrocket/view/blocs/setting/setting_bloc.dart';
import 'package:adminrocket/view/widgets/buttons/btn_footer_fixed.dart';
import 'package:adminrocket/view/widgets/choose_custom/custom_dropdown.dart';
import 'package:adminrocket/view/widgets/choose_custom/custom_slide.dart';
import 'package:adminrocket/view/widgets/containers/container_car.dart';
import 'package:adminrocket/view/widgets/containers/container_category.dart';
import 'package:adminrocket/view/widgets/content/content_service.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:adminrocket/core/app_route/app_route.gr.dart';
import 'package:adminrocket/core/custom/custom_colors.dart';
import 'package:adminrocket/core/ext.dart';
import 'package:adminrocket/view/blocs/appointment/appointment_bloc.dart';
import 'package:adminrocket/view/widgets/addition/dotted_line.dart';
import 'package:adminrocket/view/widgets/overlays/show_alert.dart';
import 'package:flutter_svg/flutter_svg.dart';

@RoutePage()
class AppointmentPage extends StatefulWidget {
  final List<Area> areas;
  final List<CategoryService> categories;
  final List<Service> services;

  const AppointmentPage({
    super.key,
    required this.areas,
    required this.categories,
    required this.services
  });

  @override
  State<AppointmentPage> createState() => _AppointmentPageState();
}

class _AppointmentPageState extends State<AppointmentPage> {
  TextEditingController nameController0 = TextEditingController();
  TextEditingController phoneController0 = TextEditingController();
  TextEditingController carNameController0 = TextEditingController();
  TextEditingController carPlatController0 = TextEditingController();
  TextEditingController carColorController0 = TextEditingController();

  TextEditingController nameController1 = TextEditingController();
  TextEditingController phoneController1 = TextEditingController();
  TextEditingController carNameController1 = TextEditingController();
  TextEditingController carPlatController1 = TextEditingController();
  TextEditingController carColorController1 = TextEditingController();

  @override
  void dispose() {
    nameController0.dispose();
    phoneController0.dispose();
    carNameController0.dispose();
    carPlatController0.dispose();
    carColorController0.dispose();

    nameController1.dispose();
    phoneController1.dispose();
    carNameController1.dispose();
    carPlatController1.dispose();
    carColorController1.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final filteredCategories = widget.categories.where((category) {
      return widget.areas.any(
        (area) => area.allowedCategories!.contains(category.id),
      );
    }).toList();

    return SafeArea(
      child: Stack(
        children: [
          ScrollConfiguration(
            behavior: const ScrollBehavior().copyWith(overscroll: false),
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: Column(  
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    0.height16,
                    BlocSelector<AppointmentBloc, AppointmentState, int>(
                      selector: (state) => state.selectedIndex,
                      builder: (_, index) => Align(
                        alignment: Alignment.center,
                        child: CustomSlide(  
                          selectedIndex: index,
                          items: const ['Member', 'Non Member'],
                          fontSize: 14,
                          onChange: (val) {
                            context.read<AppointmentBloc>().add(AppointmentEvent.onIndexChange(
                              index: val
                            ));

                            context.read<AppointmentBloc>().add(const AppointmentEvent.onResetSelectedData());

                            nameController0.text = '';
                            phoneController0.text = '';
                            carNameController0.text = '';
                            carPlatController0.text = '';
                            carColorController0.text = '';

                            nameController1.text = '';
                            phoneController1.text = '';
                            carNameController1.text = '';
                            carPlatController1.text = '';
                            carColorController1.text = '';
                          },
                        ),
                      ),
                    ),
                    0.height32,
                    const Text(  
                      'Data Pemilik',
                      style: TextStyle(  
                        fontSize: 14,
                        color: Colors.black,
                        fontWeight: FontWeight.bold
                      )
                    ),
                    0.height20,
                    const Text(  
                      'Nama',
                      style: TextStyle(  
                        fontSize: 12,
                        color: Colors.black,
                        fontWeight: FontWeight.normal
                      )
                    ),
                    0.height8,
                    BlocSelector<AppointmentBloc, AppointmentState, int>(
                      selector: (state) => state.selectedIndex,
                      builder: (_, index) => index == 0 ? BlocSelector<AppointmentBloc, AppointmentState, User?>(
                        selector: (state) => state.selectedUser,
                        builder: (_, selectedUser) => BlocSelector<AppointmentBloc, AppointmentState, List<User>>(
                          selector: (state) => state.searchedUsers,
                          builder: (_, searchUser) {
                            final users = context.read<GetterBloc>().state.users;
                            nameController0.text = selectedUser?.name ?? '';
                      
                            return Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                SizedBox(
                                  width: MediaQuery.of(context).size.width - 24,
                                  height: 50,
                                  child: BlocSelector<AppointmentBloc, AppointmentState, User?>(
                                    selector: (state) => state.selectedUser,
                                    builder: (_, user) => TextField(
                                      controller: nameController0,
                                      decoration: InputDecoration(
                                        isDense: true,
                                        prefixIcon: Padding(
                                        padding: const EdgeInsets.only(left: 12, right: 8, top: 16, bottom: 16), 
                                          child: SvgPicture.asset(
                                            user?.name != null
                                              ? CustomSvg.userActive
                                              : CustomSvg.userInactive,
                                            fit: BoxFit.contain,
                                          ),
                                        ),
                                        hintText: 'Nama Pemilik',
                                        hintStyle: const TextStyle(  
                                          color: CustomColors.grey,
                                          fontSize: 12
                                        ),
                                        fillColor: Colors.white
                                      ),
                                      onChanged: (val) {
                                        context.read<AppointmentBloc>().add(AppointmentEvent.onSearchUser(
                                          query: val,
                                          users: users
                                        ));
                                      },
                                    ),
                                  ),
                                ),
                                AnimatedContainer(
                                  duration: const Duration(milliseconds: 400),
                                  height: searchUser.isNotEmpty ? (min(searchUser.length, 3) * 46) + 30 : 0,
                                  width: MediaQuery.of(context).size.width - 24,
                                  margin: const EdgeInsets.only(top: 8),
                                  padding: const EdgeInsets.all(8),
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    border: Border.all(color: Colors.grey.shade300),
                                    borderRadius: BorderRadius.circular(8),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.black.withValues(alpha: 0.05),
                                        blurRadius: 5,
                                      ),
                                    ],
                                  ),
                                  child: SingleChildScrollView(
                                    child: Column(
                                      children: searchUser.map((u) {
                                        return GestureDetector(
                                          onTap: () {
                                            // update AppointmentBloc dengan user terpilih
                                            context.read<AppointmentBloc>().add(
                                              AppointmentEvent.onSelectedUserChange(
                                                selectedUser: u,
                                              ),
                                            );
                        
                                            context.read<AppointmentBloc>().add(const AppointmentEvent.onSearchUser(
                                              query: '',
                                              users: []
                                            ));
                                    
                                            // isi textfield dengan nama user terpilih
                                            nameController0.text = u.name ?? '';
                                          },
                                          child: Container(  
                                            height: 46,
                                            width: MediaQuery.of(context).size.width - 24,
                                            padding: const EdgeInsets.all(4),
                                            margin: const EdgeInsets.only(bottom: 8),
                                            decoration: BoxDecoration(
                                              color: CustomColors.semiWhite,
                                              borderRadius: BorderRadius.circular(8)
                                            ),
                                            child: Column(  
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: [
                                                Text(  
                                                  u.name ?? '-',
                                                  style: const TextStyle(  
                                                    color: Colors.black,
                                                    fontWeight: FontWeight.normal,
                                                    fontSize: 12
                                                  )
                                                ),
                                                0.height4,
                                                Text(  
                                                  formatPhoneNumber(u.phone ?? '-'),
                                                  style: const TextStyle(  
                                                    color: Colors.black,
                                                    fontWeight: FontWeight.normal,
                                                    fontSize: 12
                                                  )
                                                )
                                              ],
                                            )
                                          ),
                                        );
                                      }).toList(),
                                    ),
                                  ),
                                ),
                              ],
                            );
                          },
                        ),
                      ) : SizedBox(
                          width: MediaQuery.of(context).size.width - 24,
                          height: 50,
                          child: BlocSelector<AppointmentBloc, AppointmentState, User?>(
                            selector: (state) => state.selectedUser,
                            builder: (_, user) => TextField(
                              controller: nameController1,
                              decoration: InputDecoration(
                                isDense: true,
                                prefixIcon: Padding(
                                padding: const EdgeInsets.only(left: 12, right: 8, top: 16, bottom: 16), 
                                  child: SvgPicture.asset(
                                    user?.name != null
                                      ? CustomSvg.userActive
                                      : CustomSvg.userInactive,
                                    fit: BoxFit.contain,
                                  ),
                                ),
                                hintText: 'Nama Pemilik',
                                hintStyle: const TextStyle(  
                                  color: CustomColors.grey,
                                  fontSize: 12
                                ),
                                fillColor: Colors.white
                              ),
                              onChanged: (val) {
                                context.read<AppointmentBloc>().add(AppointmentEvent.onSelectedUserChange(
                                  selectedUser: user != null ? user.copyWith(  
                                    name: val
                                  ) : User(  
                                    name: val
                                  )
                                ));
                              },
                            ),
                          ),
                        )
                    ),
                    0.height12,
                    const Text(  
                      'Nomer HP',
                      style: TextStyle(  
                        fontSize: 12,
                        color: Colors.black,
                        fontWeight: FontWeight.normal
                      )
                    ),
                    0.height8,
                    BlocSelector<AppointmentBloc, AppointmentState, int>(
                      selector: (state) => state.selectedIndex,
                      builder: (_, index) => index == 0 ? BlocSelector<AppointmentBloc, AppointmentState, User?>(
                        selector: (state) => state.selectedUser,
                        builder: (_, user) {
                          phoneController0.text = formatPhoneNumber(user?.phone ?? '-');
                          
                          return SizedBox(
                            width: MediaQuery.of(context).size.width - 24,
                            height: 50,
                            child: TextField(
                              controller: phoneController0,
                              onChanged: (val) {
                                context.read<AppointmentBloc>().add(AppointmentEvent.onSelectedUserChange(
                                  selectedUser: user != null ? user.copyWith(  
                                    phone: val
                                  ) : null
                                ));
                              },
                              decoration: InputDecoration(
                                isDense: true,
                                prefixIcon: Padding(
                                padding: const EdgeInsets.only(left: 12, right: 8, top: 16, bottom: 16), 
                                  child: SvgPicture.asset(
                                    user?.phone != null
                                      ? CustomSvg.phoneActive
                                      : CustomSvg.phoneInactive,
                                    fit: BoxFit.contain,
                                  ),
                                ),
                                hintText: 'Masukan Nomor HP',
                                hintStyle: const TextStyle(  
                                  color: CustomColors.grey,
                                  fontSize: 12
                                ),
                                fillColor: Colors.white
                              ),
                              keyboardType: TextInputType.number,
                              inputFormatters: [
                                FilteringTextInputFormatter.digitsOnly,
                                formatPhone()
                              ],
                            ),
                          );
                        }
                      ) : BlocSelector<AppointmentBloc, AppointmentState, User?>(
                          selector: (state) => state.selectedUser,
                          builder: (_, user) => SizedBox(
                            width: MediaQuery.of(context).size.width - 24,
                            height: 50,
                            child: TextField(
                              controller: phoneController1,
                              decoration: InputDecoration(
                                isDense: true,
                                prefixIcon: Padding(
                                padding: const EdgeInsets.only(left: 12, right: 8, top: 16, bottom: 16), 
                                  child: SvgPicture.asset(
                                    user?.phone != null
                                      ? CustomSvg.phoneActive
                                      : CustomSvg.phoneInactive,
                                    fit: BoxFit.contain,
                                  ),
                                ),
                                hintText: 'Masukan Nomor HP',
                                hintStyle: const TextStyle(  
                                  color: CustomColors.grey,
                                  fontSize: 12
                                ),
                                fillColor: Colors.white
                              ),
                              onChanged: (val) {
                                context.read<AppointmentBloc>().add(AppointmentEvent.onSelectedUserChange(
                                  selectedUser: user != null ? user.copyWith(  
                                    phone: val
                                  ) : User(  
                                    phone: val
                                  )
                                ));
                              },
                              keyboardType: TextInputType.number,
                              inputFormatters: [
                                FilteringTextInputFormatter.digitsOnly,
                                formatPhone()
                              ],
                            ),
                          ),
                        ),
                    ),
                    BlocSelector<AppointmentBloc, AppointmentState, int>(
                      selector: (state) => state.selectedIndex,
                      builder: (_, index) => index == 0 ? Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          0.height12,
                          const Text(  
                            'Plat Kendaraan',
                            style: TextStyle(  
                              fontSize: 12,
                              color: Colors.black,
                              fontWeight: FontWeight.normal
                            )
                          ),
                          0.height8,
                          BlocSelector<AppointmentBloc, AppointmentState, List<Car>>(
                            selector: (state) => state.searchedCars,
                            builder: (_, searchedCars) => BlocSelector<AppointmentBloc, AppointmentState, Car?>(
                              selector: (state) => state.selectedCar,
                              builder: (_, car) {
                                WidgetsBinding.instance.addPostFrameCallback((_) {
                                  carPlatController0.text = car?.plate ?? '';
                                });
            
                                final cars = context.read<SettingBloc>().state.cars;
                                final users = context.read<GetterBloc>().state.users;
                                
                                return Column(
                                  children: [
                                    SizedBox(
                                      width: MediaQuery.of(context).size.width - 24,
                                      height: 50,
                                      child: TextField(
                                        controller: carPlatController0,
                                        onChanged: (val) {
                                          context.read<AppointmentBloc>().add(AppointmentEvent.onSearchCar(
                                            query: val,
                                            cars: cars
                                          ));
                                        },
                                        decoration: InputDecoration(
                                          isDense: true,
                                          prefixIcon: Padding(
                                          padding: const EdgeInsets.only(left: 12, right: 8, top: 16, bottom: 16), 
                                            child: SvgPicture.asset(
                                              car?.plate != null
                                                ? CustomSvg.platActive
                                                : CustomSvg.platInactive,
                                              fit: BoxFit.contain,
                                            ),
                                          ),
                                          hintText: 'Plat',
                                          hintStyle: const TextStyle(  
                                            color: CustomColors.grey,
                                            fontSize: 12
                                          ),
                                          fillColor: Colors.white
                                        ),
                                        keyboardType: TextInputType.name,
                                      ),
                                    ),
                                    AnimatedContainer(
                                      duration: const Duration(milliseconds: 400),
                                      height: searchedCars.isNotEmpty ? (min(searchedCars.length, 3) * 46) + 30 : 0,
                                      width: MediaQuery.of(context).size.width - 24,
                                      margin: const EdgeInsets.only(top: 8),
                                      padding: const EdgeInsets.all(8),
                                      decoration: BoxDecoration(
                                        color: Colors.white,
                                        border: Border.all(color: Colors.grey.shade300),
                                        borderRadius: BorderRadius.circular(8),
                                        boxShadow: [
                                          BoxShadow(
                                            color: Colors.black.withValues(alpha: 0.05),
                                            blurRadius: 5,
                                          ),
                                        ],
                                      ),
                                      child: SingleChildScrollView(
                                        child: Column(
                                          children: searchedCars.map((c) {
                                            
                                            return GestureDetector(
                                              onTap: () {
                                                final selected = users.any((u) => u.id == c.userId)
                                                  ? users.firstWhere((u) => u.id == c.userId)
                                                  : null;

                                                // update AppointmentBloc dengan user terpilih
                                                context.read<AppointmentBloc>().add(
                                                  AppointmentEvent.onSelectedCarChange(
                                                    selectedCar: c,
                                                  ),
                                                );
                      
                                                context.read<AppointmentBloc>().add(
                                                  AppointmentEvent.onSelectedUserChange(
                                                    selectedUser: selected
                                                  ),
                                                );
                            
                                                context.read<AppointmentBloc>().add(const AppointmentEvent.onSearchCar(
                                                  query: '',
                                                  cars: []
                                                ));
                                        
                                                // isi textfield dengan nama user terpilih
                                                carPlatController0.text = c.plate ?? '';
                                              },
                                              child: Container(  
                                                height: 46,
                                                width: MediaQuery.of(context).size.width - 24,
                                                padding: const EdgeInsets.all(4),
                                                margin: const EdgeInsets.only(bottom: 8),
                                                decoration: BoxDecoration(
                                                  color: CustomColors.semiWhite,
                                                  borderRadius: BorderRadius.circular(8)
                                                ),
                                                child: Column(  
                                                  crossAxisAlignment: CrossAxisAlignment.start,
                                                  children: [
                                                    Text(  
                                                      c.brand ?? '-',
                                                      style: const TextStyle(  
                                                        color: Colors.black,
                                                        fontWeight: FontWeight.normal,
                                                        fontSize: 12
                                                      )
                                                    ),
                                                    0.height4,
                                                    Text(  
                                                      c.plate ?? '-',
                                                      style: const TextStyle(  
                                                        color: Colors.black,
                                                        fontWeight: FontWeight.normal,
                                                        fontSize: 12
                                                      )
                                                    )
                                                  ],
                                                )
                                              ),
                                            );
                                          }).toList(),
                                        ),
                                      ),
                                    ),
                                  ],
                                );
                              }
                            ),
                          ),
                        ],
                      ) : const SizedBox.shrink(),
                    ),
                    0.height32,
                    BlocSelector<AppointmentBloc, AppointmentState, int>(  
                      selector: (state) => state.selectedIndex,
                      builder: (_, index) => index == 0 ? Column(  
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(  
                            'Pilih 1 Kendaraan',
                            style: TextStyle(  
                              fontWeight: FontWeight.w500,
                              fontSize: 14
                            ),
                          ),
                          0.height20,
                          BlocSelector<AppointmentBloc, AppointmentState, User?>(
                            selector: (state) => state.selectedUser,
                            builder: (_, selectedUser) {
                              final cars = context.read<SettingBloc>().state.cars;
            
                              // filter mobil sesuai user
                              final filteredCars = (selectedUser == null)
                                  ? <Car>[]
                                  : cars.where((car) => car.userId == selectedUser.id).toList();
            
                              return Column(
                                children: filteredCars.map((car) {
                                  return ContainerCar(
                                    car: car,
                                    onChanged: (val) {
                                      context.read<AppointmentBloc>().add(
                                        AppointmentEvent.onSelectedCarChange(selectedCar: car),
                                      );
                                    },
                                  );
                                }).toList(),
                              );
                            },
                          )
                        ],
                      ) : Column(  
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(  
                            'Data Kendaraan',
                            style: TextStyle(  
                              fontSize: 14,
                              color: Colors.black,
                              fontWeight: FontWeight.bold
                            )
                          ),
                          0.height20,
                          const Text(  
                            'Merk Kendaraan',
                            style: TextStyle(  
                              fontSize: 12,
                              color: Colors.black,
                              fontWeight: FontWeight.normal
                            )
                          ),
                          0.height8,
                          BlocSelector<AppointmentBloc, AppointmentState, Car?>(
                            selector: (state) => state.selectedCar,
                            builder: (_, car) => SizedBox(
                              width: MediaQuery.of(context).size.width - 24,
                              height: 50,
                              child: TextField(
                                controller: carNameController1,
                                onChanged: (val) {
                                  context.read<AppointmentBloc>().add(AppointmentEvent.onSelectedCarChange(
                                    selectedCar: car != null ? car.copyWith(  
                                      brand: val
                                    ) : Car(  
                                      brand: val
                                    )
                                  ));
                                },
                                decoration: InputDecoration(
                                  isDense: true,
                                  prefixIcon: Padding(
                                  padding: const EdgeInsets.only(left: 12, right: 8, top: 16, bottom: 16), 
                                    child: SvgPicture.asset(
                                      car?.brand != null
                                        ? CustomSvg.carActive
                                        : CustomSvg.carInactive,
                                      fit: BoxFit.contain,
                                    ),
                                  ),
                                  hintText: 'Masukan Merk Kendaraan',
                                  hintStyle: const TextStyle(  
                                    color: CustomColors.grey,
                                    fontSize: 12
                                  ),
                                  fillColor: Colors.white
                                ),
                                keyboardType: TextInputType.name,
                              ),
                            ),
                          ),
                          0.height12,
                          Row(  
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              SizedBox(
                                width: (MediaQuery.of(context).size.width - 24 - 8) / 2,
                                child: const Text(  
                                  'Plat Nomor',
                                  style: TextStyle(  
                                    fontSize: 12,
                                    fontWeight: FontWeight.normal
                                  )
                                ),
                              ),
                              SizedBox(
                                width: (MediaQuery.of(context).size.width - 24 - 8) / 2,
                                child: const Text(  
                                  'Warna',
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
                              BlocSelector<AppointmentBloc, AppointmentState, Car?>(
                                selector: (state) => state.selectedCar,
                                builder: (_, car) => SizedBox(
                                  width: (MediaQuery.of(context).size.width - 24 - 8) / 2,
                                  height: 50,
                                  child: TextField(
                                    controller: carPlatController1,
                                    onChanged: (val) {
                                      context.read<AppointmentBloc>().add(AppointmentEvent.onSelectedCarChange(
                                        selectedCar: car != null ? car.copyWith(  
                                          plate: val
                                        ) : Car(  
                                          plate: val
                                        )
                                      ));
                                    },
                                    decoration: InputDecoration(
                                      isDense: true,
                                      prefixIcon: Padding(
                                      padding: const EdgeInsets.only(left: 12, right: 8, top: 16, bottom: 16), 
                                        child: SvgPicture.asset(
                                          car?.plate != null
                                            ? CustomSvg.platActive
                                            : CustomSvg.platInactive,
                                          fit: BoxFit.contain,
                                        ),
                                      ),
                                      hintText: 'Plat',
                                      hintStyle: const TextStyle(  
                                        color: CustomColors.grey,
                                        fontSize: 12
                                      ),
                                      fillColor: Colors.white
                                    ),
                                    keyboardType: TextInputType.name,
                                  ),
                                ),
                              ),
                              BlocSelector<AppointmentBloc, AppointmentState, Car?>(
                                selector: (state) => state.selectedCar,
                                builder: (_, car) => SizedBox(
                                  width: (MediaQuery.of(context).size.width - 24 - 8) / 2,
                                  height: 50,
                                  child: TextField(
                                    controller: carColorController1,
                                    onChanged: (val) {
                                      context.read<AppointmentBloc>().add(AppointmentEvent.onSelectedCarChange(
                                        selectedCar: car != null ? car.copyWith(  
                                          color: val
                                        ) : Car(  
                                          color: val
                                        )
                                      ));
                                    },
                                    decoration: InputDecoration(
                                      isDense: true,
                                      prefixIcon: Padding(
                                      padding: const EdgeInsets.only(left: 12, right: 8, top: 16, bottom: 16), 
                                        child: SvgPicture.asset(
                                          car?.color != null
                                            ? CustomSvg.colorActive
                                            : CustomSvg.colorInactive,
                                          fit: BoxFit.contain,
                                        ),
                                      ),
                                      hintText: 'Warna',
                                      hintStyle: const TextStyle(  
                                        color: CustomColors.grey,
                                        fontSize: 12
                                      ),
                                      fillColor: Colors.white
                                    ),
                                    keyboardType: TextInputType.name,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          0.height12,
                          const Text(  
                            'Ukuran',
                            style: TextStyle(  
                              fontSize: 12,
                              color: Colors.black,
                              fontWeight: FontWeight.normal
                            )
                          ),
                          0.height8,
                          BlocSelector<AppointmentBloc, AppointmentState, Car?>(
                            selector: (state) => state.selectedCar,
                            builder: (_, car) => CustomDropdown(
                              selectedItem: car?.size,
                              onChanged: (val) {
                                context.read<AppointmentBloc>().add(AppointmentEvent.onSelectedCarChange(
                                  selectedCar: car != null ? car.copyWith(  
                                    size: val
                                  ) : Car(  
                                    size: val
                                  )
                                ));
                              },
                              itemLabel: (val) => val,
                              icon: CustomSvg.ruler,
                              hint: 'Pilih Ukuran Kendaraan',
                              items: const ['Small', 'Medium', 'Large']
                            ),
                          ),
                        ],
                      )
                    ),
                    0.height24,
                    const DottedLine(),
                    0.height24,
                    const Text(  
                      'Pilih Layanan',
                      style: TextStyle(  
                        fontWeight: FontWeight.bold,
                        fontSize: 16
                      ),
                    ),
                    0.height20,
                    Column(
                      children: filteredCategories.map((category) {
                        final servicesWith = widget.services
                          .where((s) => s.categoryId == category.id)
                          .toList();
            
                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            ContainerCategory(
                              category: category, 
                            ),
                            0.height8,
                            BlocSelector<AppointmentBloc, AppointmentState, List<Service>?>(
                              selector: (state) => state.selectedServices,
                              builder: (_, selectedServices) => BlocSelector<AppointmentBloc, AppointmentState, Car?>(
                                selector: (state) => state.selectedCar,
                                builder: (_, car) => ContentService(  
                                  data: servicesWith,
                                  category: category,
                                  selectedServices: selectedServices?.toSet() ?? {},
                                  size: car?.size?.toLowerCase(),
                                  onChanged: (val) {
                                    context.read<AppointmentBloc>().add(AppointmentEvent.onSelectedServiceChange(
                                      selectedService: val,
                                      choose: category.choose
                                    ));
                                  },
                                ),
                              ),
                            ),
                            0.height20
                          ],
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: 90 + 12)
                  ],
                ),
              )
            ),
          ),
          BlocSelector<AppointmentBloc, AppointmentState, int>(
            selector: (state) => state.selectedIndex,
            builder: (_, selectedIndex) => BlocSelector<AppointmentBloc, AppointmentState, List<Service>?>(
              selector: (state) => state.selectedServices,
              builder: (_, selectedServices) => BlocSelector<AppointmentBloc, AppointmentState, Car?>(
                selector: (state) => state.selectedCar,
                builder: (_, car) => BlocSelector<AppointmentBloc, AppointmentState, User?>(
                  selector: (state) => state.selectedUser,
                  builder: (_, user) {
                  final mandatoryCategoryIds = filteredCategories
                      .where((c) => c.isMandatory == true)
                      .map((c) => c.id)
                      .toSet();
                            
                  final selectedCategoryIds = (selectedServices ?? [])
                      .map((s) => s.categoryId)
                      .toSet();
                            
                  final allMandatorySelected = mandatoryCategoryIds
                      .every((id) => selectedCategoryIds.contains(id));
                            
                  final canProceed = (car != null) && allMandatorySelected && user != null;
                            
                  return BtnFooterFixed(
                    text: 'Selanjutnya',
                    textColor: Colors.white,
                    backgroundColor: canProceed
                        ? CustomColors.primaryColor
                        : CustomColors.grey,
                    onTap: canProceed
                        ? () {
                            if(selectedIndex == 1) {
                              context.read<AppointmentBloc>().add(AppointmentEvent.onSelectedUserChange(
                                selectedUser: User(  
                                  name: nameController1.text,
                                  phone: phoneController1.text,
                                  point: 0
                                )
                              ));
                            }
                            context.pushRoute(ScheduleRoute(
                              areas: widget.areas,
                              categories: widget.categories
                            ));
                          }
                        : () {
                          showAlert(
                            context, 
                            title: 'Perhatian', 
                            content: 'Pilihlah dengan benar'
                          );
                        },
                  );},
                ),
              ),
            ),
          ) 
        ],
      )
    );
  }
}