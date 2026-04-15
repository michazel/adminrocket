import 'package:adminrocket/core/injection/injection.dart';
import 'package:adminrocket/view/blocs/appointment/appointment_bloc.dart';
import 'package:adminrocket/view/blocs/employee/employee_bloc.dart';
import 'package:adminrocket/view/blocs/filter/filter_bloc.dart';
import 'package:adminrocket/view/blocs/finance/finance_bloc.dart';
import 'package:adminrocket/view/blocs/getter/getter_bloc.dart';
import 'package:adminrocket/view/blocs/notification/notification_bloc.dart';
import 'package:adminrocket/view/blocs/service/service_bloc.dart';
import 'package:adminrocket/view/blocs/setting/setting_bloc.dart';
import 'package:adminrocket/view/blocs/stock/stock_bloc.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

@RoutePage()
class HomeWrapperPage extends StatelessWidget implements AutoRouteWrapper {
  const HomeWrapperPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const AutoRouter();
  }
  
  @override
  Widget wrappedRoute(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => getIt<SettingBloc>()
        ),
        BlocProvider(
          create: (_) => getIt<AppointmentBloc>()
        ),
        BlocProvider(
          create: (_) => getIt<NotificationBloc>()
        ),
        BlocProvider(
          create: (_) => getIt<StockBloc>()..add(const StockEvent.onLoad())
        ),
        BlocProvider(
          create: (_) => getIt<ServiceBloc>()..add(const ServiceEvent.onLoadService())
        ),
        BlocProvider(
          create: (_) => getIt<FinanceBloc>()
        ),
        BlocProvider(
          create: (_) => getIt<EmployeeBloc>()
        ),
        BlocProvider(
          lazy: false,
          create: (_) => getIt<GetterBloc>()..add(const GetterEvent.onLoad())
        ),
        BlocProvider(
          create: (_) => getIt<FilterBloc>()
        ),
      ],
      child: this
    );
  }
}