import 'package:adminrocket/core/app_route/app_route.gr.dart';
import 'package:adminrocket/core/custom/custom_colors.dart';
import 'package:adminrocket/core/ext.dart';
import 'package:adminrocket/model/car/car.dart';
import 'package:adminrocket/view/blocs/filter/filter_bloc.dart';
import 'package:adminrocket/view/blocs/getter/getter_bloc.dart';
import 'package:adminrocket/view/blocs/setting/setting_bloc.dart';
import 'package:adminrocket/view/widgets/containers/container_customer.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

@RoutePage()
class CustomerPage extends StatefulWidget {
  const CustomerPage({super.key});

  @override
  State<CustomerPage> createState() => _CustomerPageState();
}

class _CustomerPageState extends State<CustomerPage> {
  final TextEditingController searchController = TextEditingController();

  @override
  void dispose() {
    searchController.dispose();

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
                child: TextField(  
                  controller: searchController,
                  onChanged: (val) {
                    context.read<GetterBloc>().add(GetterEvent.onSearchUser(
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
                  ),
                ),
              ),
              0.height20,
              Container(
                width: MediaQuery.of(context).size.width,
                height: 0.5,
                color: CustomColors.grey
              ),
              0.height20,
              Padding(  
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: BlocSelector<SettingBloc, SettingState, List<Car>>(
                  selector: (state) => state.cars,
                  builder: (_, cars) => BlocBuilder<GetterBloc, GetterState>(
                    builder: (_, state) {
                      final usersToShow = state.searchedUsers.isNotEmpty || (searchController.text.isNotEmpty)
                        ? state.searchedUsers
                        : state.users;
                  
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: usersToShow.map((user) {
                          final car = cars.firstWhere((c) => c.userId == user.id,
                          orElse: () => const Car());
                  
                          final filterCars = cars
                          .where((c) => c.userId == user.id)
                          .toList();
                      
                          return ContainerCustomer(
                            user: user,
                            car: car,
                            onTapHistory: () {
                              context.pushRoute(TransactionHistoryRoute(
                                userId: user.id!
                              )).whenComplete(() {
                                if(context.mounted) context.read<FilterBloc>().add(const FilterEvent.onReset());
                              });
                            },
                            onTapProfile: () {
                              context.pushRoute(DetailCustomerRoute(
                                user: user,
                                cars: filterCars
                              ));
                            },
                          );
                        }).toList(),
                      );
                    }
                  ),
                )
              ),
              0.height12
            ],
          ),
        ),
      )
    );
  }
}