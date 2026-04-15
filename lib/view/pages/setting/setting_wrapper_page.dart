import 'package:adminrocket/core/injection/injection.dart';
import 'package:adminrocket/view/blocs/setting/setting_bloc.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

@RoutePage()
class SettingWrapperPage extends StatelessWidget implements AutoRouteWrapper {
  const SettingWrapperPage({super.key});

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
      ], 
      child: this
    );
  }
}