// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:flutter_appauth/flutter_appauth.dart' as _i337;
import 'package:flutter_secure_storage/flutter_secure_storage.dart' as _i558;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;

import '../../view/blocs/appointment/appointment_bloc.dart' as _i969;
import '../../view/blocs/employee/employee_bloc.dart' as _i57;
import '../../view/blocs/filter/filter_bloc.dart' as _i1053;
import '../../view/blocs/finance/finance_bloc.dart' as _i349;
import '../../view/blocs/getter/getter_bloc.dart' as _i322;
import '../../view/blocs/notification/notification_bloc.dart' as _i457;
import '../../view/blocs/service/service_bloc.dart' as _i738;
import '../../view/blocs/setting/setting_bloc.dart' as _i133;
import '../../view/blocs/stock/stock_bloc.dart' as _i46;
import '../auth/token_manager.dart' as _i428;
import '../network/http_client.dart' as _i1069;
import 'register_module.dart' as _i291;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final registerModule = _$RegisterModule();
    gh.factory<_i969.AppointmentBloc>(() => _i969.AppointmentBloc());
    gh.factory<_i322.GetterBloc>(() => _i322.GetterBloc());
    gh.factory<_i46.StockBloc>(() => _i46.StockBloc());
    gh.factory<_i1053.FilterBloc>(() => _i1053.FilterBloc());
    gh.factory<_i349.FinanceBloc>(() => _i349.FinanceBloc());
    gh.factory<_i457.NotificationBloc>(() => _i457.NotificationBloc());
    gh.factory<_i57.EmployeeBloc>(() => _i57.EmployeeBloc());
    gh.factory<_i738.ServiceBloc>(() => _i738.ServiceBloc());
    gh.lazySingleton<_i558.FlutterSecureStorage>(() => registerModule.storage);
    gh.lazySingleton<_i337.FlutterAppAuth>(() => registerModule.appAuth);
    gh.lazySingleton<_i133.SettingBloc>(() => _i133.SettingBloc());
    gh.lazySingleton<_i428.TokenManager>(
      () => _i428.TokenManager(
        gh<_i558.FlutterSecureStorage>(),
        gh<_i337.FlutterAppAuth>(),
      ),
    );
    gh.lazySingleton<_i1069.HttpClient>(
      () => _i1069.HttpClient(gh<_i428.TokenManager>()),
    );
    return this;
  }
}

class _$RegisterModule extends _i291.RegisterModule {}
