// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouterGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:adminrocket/model/appt/appt.dart' as _i40;
import 'package:adminrocket/model/area/area.dart' as _i35;
import 'package:adminrocket/model/car/car.dart' as _i39;
import 'package:adminrocket/model/category_service/category_service.dart'
    as _i36;
import 'package:adminrocket/model/holiday/holiday.dart' as _i42;
import 'package:adminrocket/model/service/service.dart' as _i37;
import 'package:adminrocket/model/shop/shop.dart' as _i41;
import 'package:adminrocket/model/user/user.dart' as _i38;
import 'package:adminrocket/view/pages/auth/add_profile_page.dart' as _i2;
import 'package:adminrocket/view/pages/auth/auth_page.dart' as _i6;
import 'package:adminrocket/view/pages/auth/auth_wrapper_page.dart' as _i7;
import 'package:adminrocket/view/pages/auth/finished_account_page.dart' as _i17;
import 'package:adminrocket/view/pages/dashboard/dashboard_page.dart' as _i10;
import 'package:adminrocket/view/pages/dashboard/dashboard_wrapper_page.dart'
    as _i11;
import 'package:adminrocket/view/pages/home/all_stock_page.dart' as _i3;
import 'package:adminrocket/view/pages/home/cashier/appointment_page.dart'
    as _i5;
import 'package:adminrocket/view/pages/home/cashier/checkout_page.dart' as _i8;
import 'package:adminrocket/view/pages/home/cashier/schedule_page.dart' as _i26;
import 'package:adminrocket/view/pages/home/finance/add_finance_page.dart'
    as _i1;
import 'package:adminrocket/view/pages/home/finance/detail_edit_finance_page.dart'
    as _i13;
import 'package:adminrocket/view/pages/home/finance/finance_page.dart' as _i16;
import 'package:adminrocket/view/pages/home/home_page.dart' as _i18;
import 'package:adminrocket/view/pages/home/home_wrapper_page.dart' as _i19;
import 'package:adminrocket/view/pages/home/hr/customer_page.dart' as _i9;
import 'package:adminrocket/view/pages/home/hr/detail_customer_page.dart'
    as _i12;
import 'package:adminrocket/view/pages/home/hr/employee_page.dart' as _i15;
import 'package:adminrocket/view/pages/home/notification_page.dart' as _i24;
import 'package:adminrocket/view/pages/home/service/mgt_area_page.dart' as _i20;
import 'package:adminrocket/view/pages/home/service/mgt_service_page.dart'
    as _i23;
import 'package:adminrocket/view/pages/home/service/service_page.dart' as _i28;
import 'package:adminrocket/view/pages/home/transaction/all_transaction_page.dart'
    as _i4;
import 'package:adminrocket/view/pages/home/transaction/detail_transaction_page.dart'
    as _i14;
import 'package:adminrocket/view/pages/home/transaction/transaction_history_page.dart'
    as _i32;
import 'package:adminrocket/view/pages/setting/mgt_holiday_page.dart' as _i21;
import 'package:adminrocket/view/pages/setting/mgt_holiday_time_page.dart'
    as _i22;
import 'package:adminrocket/view/pages/setting/profile_page.dart' as _i25;
import 'package:adminrocket/view/pages/setting/schedule_shop_page.dart' as _i27;
import 'package:adminrocket/view/pages/setting/setting_page.dart' as _i29;
import 'package:adminrocket/view/pages/setting/setting_wrapper_page.dart'
    as _i30;
import 'package:adminrocket/view/pages/setting/shop_page.dart' as _i31;
import 'package:auto_route/auto_route.dart' as _i33;
import 'package:flutter/material.dart' as _i34;

/// generated route for
/// [_i1.AddFinancePage]
class AddFinanceRoute extends _i33.PageRouteInfo<AddFinanceRouteArgs> {
  AddFinanceRoute({
    _i34.Key? key,
    required String type,
    List<_i33.PageRouteInfo>? children,
  }) : super(
         AddFinanceRoute.name,
         args: AddFinanceRouteArgs(key: key, type: type),
         initialChildren: children,
       );

  static const String name = 'AddFinanceRoute';

  static _i33.PageInfo page = _i33.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<AddFinanceRouteArgs>();
      return _i1.AddFinancePage(key: args.key, type: args.type);
    },
  );
}

class AddFinanceRouteArgs {
  const AddFinanceRouteArgs({this.key, required this.type});

  final _i34.Key? key;

  final String type;

  @override
  String toString() {
    return 'AddFinanceRouteArgs{key: $key, type: $type}';
  }
}

/// generated route for
/// [_i2.AddProfilePage]
class AddProfileRoute extends _i33.PageRouteInfo<AddProfileRouteArgs> {
  AddProfileRoute({
    _i34.Key? key,
    required Map<String, dynamic> data,
    List<_i33.PageRouteInfo>? children,
  }) : super(
         AddProfileRoute.name,
         args: AddProfileRouteArgs(key: key, data: data),
         initialChildren: children,
       );

  static const String name = 'AddProfileRoute';

  static _i33.PageInfo page = _i33.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<AddProfileRouteArgs>();
      return _i2.AddProfilePage(key: args.key, data: args.data);
    },
  );
}

class AddProfileRouteArgs {
  const AddProfileRouteArgs({this.key, required this.data});

  final _i34.Key? key;

  final Map<String, dynamic> data;

  @override
  String toString() {
    return 'AddProfileRouteArgs{key: $key, data: $data}';
  }
}

/// generated route for
/// [_i3.AllStockPage]
class AllStockRoute extends _i33.PageRouteInfo<void> {
  const AllStockRoute({List<_i33.PageRouteInfo>? children})
    : super(AllStockRoute.name, initialChildren: children);

  static const String name = 'AllStockRoute';

  static _i33.PageInfo page = _i33.PageInfo(
    name,
    builder: (data) {
      return const _i3.AllStockPage();
    },
  );
}

/// generated route for
/// [_i4.AllTransactionPage]
class AllTransactionRoute extends _i33.PageRouteInfo<void> {
  const AllTransactionRoute({List<_i33.PageRouteInfo>? children})
    : super(AllTransactionRoute.name, initialChildren: children);

  static const String name = 'AllTransactionRoute';

  static _i33.PageInfo page = _i33.PageInfo(
    name,
    builder: (data) {
      return const _i4.AllTransactionPage();
    },
  );
}

/// generated route for
/// [_i5.AppointmentPage]
class AppointmentRoute extends _i33.PageRouteInfo<AppointmentRouteArgs> {
  AppointmentRoute({
    _i34.Key? key,
    required List<_i35.Area> areas,
    required List<_i36.CategoryService> categories,
    required List<_i37.Service> services,
    List<_i33.PageRouteInfo>? children,
  }) : super(
         AppointmentRoute.name,
         args: AppointmentRouteArgs(
           key: key,
           areas: areas,
           categories: categories,
           services: services,
         ),
         initialChildren: children,
       );

  static const String name = 'AppointmentRoute';

  static _i33.PageInfo page = _i33.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<AppointmentRouteArgs>();
      return _i5.AppointmentPage(
        key: args.key,
        areas: args.areas,
        categories: args.categories,
        services: args.services,
      );
    },
  );
}

class AppointmentRouteArgs {
  const AppointmentRouteArgs({
    this.key,
    required this.areas,
    required this.categories,
    required this.services,
  });

  final _i34.Key? key;

  final List<_i35.Area> areas;

  final List<_i36.CategoryService> categories;

  final List<_i37.Service> services;

  @override
  String toString() {
    return 'AppointmentRouteArgs{key: $key, areas: $areas, categories: $categories, services: $services}';
  }
}

/// generated route for
/// [_i6.AuthPage]
class AuthRoute extends _i33.PageRouteInfo<void> {
  const AuthRoute({List<_i33.PageRouteInfo>? children})
    : super(AuthRoute.name, initialChildren: children);

  static const String name = 'AuthRoute';

  static _i33.PageInfo page = _i33.PageInfo(
    name,
    builder: (data) {
      return const _i6.AuthPage();
    },
  );
}

/// generated route for
/// [_i7.AuthWrapperPage]
class AuthWrapperRoute extends _i33.PageRouteInfo<void> {
  const AuthWrapperRoute({List<_i33.PageRouteInfo>? children})
    : super(AuthWrapperRoute.name, initialChildren: children);

  static const String name = 'AuthWrapperRoute';

  static _i33.PageInfo page = _i33.PageInfo(
    name,
    builder: (data) {
      return _i33.WrappedRoute(child: const _i7.AuthWrapperPage());
    },
  );
}

/// generated route for
/// [_i8.CheckoutPage]
class CheckoutRoute extends _i33.PageRouteInfo<CheckoutRouteArgs> {
  CheckoutRoute({
    _i34.Key? key,
    required String note,
    required List<String> slotKeys,
    List<_i33.PageRouteInfo>? children,
  }) : super(
         CheckoutRoute.name,
         args: CheckoutRouteArgs(key: key, note: note, slotKeys: slotKeys),
         initialChildren: children,
       );

  static const String name = 'CheckoutRoute';

  static _i33.PageInfo page = _i33.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<CheckoutRouteArgs>();
      return _i8.CheckoutPage(
        key: args.key,
        note: args.note,
        slotKeys: args.slotKeys,
      );
    },
  );
}

class CheckoutRouteArgs {
  const CheckoutRouteArgs({
    this.key,
    required this.note,
    required this.slotKeys,
  });

  final _i34.Key? key;

  final String note;

  final List<String> slotKeys;

  @override
  String toString() {
    return 'CheckoutRouteArgs{key: $key, note: $note, slotKeys: $slotKeys}';
  }
}

/// generated route for
/// [_i9.CustomerPage]
class CustomerRoute extends _i33.PageRouteInfo<void> {
  const CustomerRoute({List<_i33.PageRouteInfo>? children})
    : super(CustomerRoute.name, initialChildren: children);

  static const String name = 'CustomerRoute';

  static _i33.PageInfo page = _i33.PageInfo(
    name,
    builder: (data) {
      return const _i9.CustomerPage();
    },
  );
}

/// generated route for
/// [_i10.DashboardPage]
class DashboardRoute extends _i33.PageRouteInfo<DashboardRouteArgs> {
  DashboardRoute({_i34.Key? key, List<_i33.PageRouteInfo>? children})
    : super(
        DashboardRoute.name,
        args: DashboardRouteArgs(key: key),
        initialChildren: children,
      );

  static const String name = 'DashboardRoute';

  static _i33.PageInfo page = _i33.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<DashboardRouteArgs>(
        orElse: () => const DashboardRouteArgs(),
      );
      return _i10.DashboardPage(key: args.key);
    },
  );
}

class DashboardRouteArgs {
  const DashboardRouteArgs({this.key});

  final _i34.Key? key;

  @override
  String toString() {
    return 'DashboardRouteArgs{key: $key}';
  }
}

/// generated route for
/// [_i11.DashboardWrapperPage]
class DashboardWrapperRoute extends _i33.PageRouteInfo<void> {
  const DashboardWrapperRoute({List<_i33.PageRouteInfo>? children})
    : super(DashboardWrapperRoute.name, initialChildren: children);

  static const String name = 'DashboardWrapperRoute';

  static _i33.PageInfo page = _i33.PageInfo(
    name,
    builder: (data) {
      return _i33.WrappedRoute(child: const _i11.DashboardWrapperPage());
    },
  );
}

/// generated route for
/// [_i12.DetailCustomerPage]
class DetailCustomerRoute extends _i33.PageRouteInfo<DetailCustomerRouteArgs> {
  DetailCustomerRoute({
    _i34.Key? key,
    required _i38.User user,
    required List<_i39.Car> cars,
    List<_i33.PageRouteInfo>? children,
  }) : super(
         DetailCustomerRoute.name,
         args: DetailCustomerRouteArgs(key: key, user: user, cars: cars),
         initialChildren: children,
       );

  static const String name = 'DetailCustomerRoute';

  static _i33.PageInfo page = _i33.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<DetailCustomerRouteArgs>();
      return _i12.DetailCustomerPage(
        key: args.key,
        user: args.user,
        cars: args.cars,
      );
    },
  );
}

class DetailCustomerRouteArgs {
  const DetailCustomerRouteArgs({
    this.key,
    required this.user,
    required this.cars,
  });

  final _i34.Key? key;

  final _i38.User user;

  final List<_i39.Car> cars;

  @override
  String toString() {
    return 'DetailCustomerRouteArgs{key: $key, user: $user, cars: $cars}';
  }
}

/// generated route for
/// [_i13.DetailEditFinancePage]
class DetailEditFinanceRoute
    extends _i33.PageRouteInfo<DetailEditFinanceRouteArgs> {
  DetailEditFinanceRoute({
    _i34.Key? key,
    required String type,
    List<_i33.PageRouteInfo>? children,
  }) : super(
         DetailEditFinanceRoute.name,
         args: DetailEditFinanceRouteArgs(key: key, type: type),
         initialChildren: children,
       );

  static const String name = 'DetailEditFinanceRoute';

  static _i33.PageInfo page = _i33.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<DetailEditFinanceRouteArgs>();
      return _i13.DetailEditFinancePage(key: args.key, type: args.type);
    },
  );
}

class DetailEditFinanceRouteArgs {
  const DetailEditFinanceRouteArgs({this.key, required this.type});

  final _i34.Key? key;

  final String type;

  @override
  String toString() {
    return 'DetailEditFinanceRouteArgs{key: $key, type: $type}';
  }
}

/// generated route for
/// [_i14.DetailTransactionPage]
class DetailTransactionRoute
    extends _i33.PageRouteInfo<DetailTransactionRouteArgs> {
  DetailTransactionRoute({
    _i34.Key? key,
    required _i40.Appt appt,
    required _i41.Shop shop,
    List<_i33.PageRouteInfo>? children,
  }) : super(
         DetailTransactionRoute.name,
         args: DetailTransactionRouteArgs(key: key, appt: appt, shop: shop),
         initialChildren: children,
       );

  static const String name = 'DetailTransactionRoute';

  static _i33.PageInfo page = _i33.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<DetailTransactionRouteArgs>();
      return _i14.DetailTransactionPage(
        key: args.key,
        appt: args.appt,
        shop: args.shop,
      );
    },
  );
}

class DetailTransactionRouteArgs {
  const DetailTransactionRouteArgs({
    this.key,
    required this.appt,
    required this.shop,
  });

  final _i34.Key? key;

  final _i40.Appt appt;

  final _i41.Shop shop;

  @override
  String toString() {
    return 'DetailTransactionRouteArgs{key: $key, appt: $appt, shop: $shop}';
  }
}

/// generated route for
/// [_i15.EmployeePage]
class EmployeeRoute extends _i33.PageRouteInfo<void> {
  const EmployeeRoute({List<_i33.PageRouteInfo>? children})
    : super(EmployeeRoute.name, initialChildren: children);

  static const String name = 'EmployeeRoute';

  static _i33.PageInfo page = _i33.PageInfo(
    name,
    builder: (data) {
      return const _i15.EmployeePage();
    },
  );
}

/// generated route for
/// [_i16.FinancePage]
class FinanceRoute extends _i33.PageRouteInfo<void> {
  const FinanceRoute({List<_i33.PageRouteInfo>? children})
    : super(FinanceRoute.name, initialChildren: children);

  static const String name = 'FinanceRoute';

  static _i33.PageInfo page = _i33.PageInfo(
    name,
    builder: (data) {
      return const _i16.FinancePage();
    },
  );
}

/// generated route for
/// [_i17.FinishedAccountPage]
class FinishedAccountRoute extends _i33.PageRouteInfo<void> {
  const FinishedAccountRoute({List<_i33.PageRouteInfo>? children})
    : super(FinishedAccountRoute.name, initialChildren: children);

  static const String name = 'FinishedAccountRoute';

  static _i33.PageInfo page = _i33.PageInfo(
    name,
    builder: (data) {
      return const _i17.FinishedAccountPage();
    },
  );
}

/// generated route for
/// [_i18.HomePage]
class HomeRoute extends _i33.PageRouteInfo<HomeRouteArgs> {
  HomeRoute({
    _i34.Key? key,
    required _i34.ValueNotifier<bool> isLockSwipe,
    List<_i33.PageRouteInfo>? children,
  }) : super(
         HomeRoute.name,
         args: HomeRouteArgs(key: key, isLockSwipe: isLockSwipe),
         initialChildren: children,
       );

  static const String name = 'HomeRoute';

  static _i33.PageInfo page = _i33.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<HomeRouteArgs>();
      return _i18.HomePage(key: args.key, isLockSwipe: args.isLockSwipe);
    },
  );
}

class HomeRouteArgs {
  const HomeRouteArgs({this.key, required this.isLockSwipe});

  final _i34.Key? key;

  final _i34.ValueNotifier<bool> isLockSwipe;

  @override
  String toString() {
    return 'HomeRouteArgs{key: $key, isLockSwipe: $isLockSwipe}';
  }
}

/// generated route for
/// [_i19.HomeWrapperPage]
class HomeWrapperRoute extends _i33.PageRouteInfo<void> {
  const HomeWrapperRoute({List<_i33.PageRouteInfo>? children})
    : super(HomeWrapperRoute.name, initialChildren: children);

  static const String name = 'HomeWrapperRoute';

  static _i33.PageInfo page = _i33.PageInfo(
    name,
    builder: (data) {
      return _i33.WrappedRoute(child: const _i19.HomeWrapperPage());
    },
  );
}

/// generated route for
/// [_i20.MgtAreaPage]
class MgtAreaRoute extends _i33.PageRouteInfo<MgtAreaRouteArgs> {
  MgtAreaRoute({
    _i34.Key? key,
    _i35.Area? area,
    required List<_i36.CategoryService> categories,
    required List<_i37.Service> allServices,
    List<String>? allowedCategories = const [],
    bool isAdd = false,
    List<_i33.PageRouteInfo>? children,
  }) : super(
         MgtAreaRoute.name,
         args: MgtAreaRouteArgs(
           key: key,
           area: area,
           categories: categories,
           allServices: allServices,
           allowedCategories: allowedCategories,
           isAdd: isAdd,
         ),
         initialChildren: children,
       );

  static const String name = 'MgtAreaRoute';

  static _i33.PageInfo page = _i33.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<MgtAreaRouteArgs>();
      return _i20.MgtAreaPage(
        key: args.key,
        area: args.area,
        categories: args.categories,
        allServices: args.allServices,
        allowedCategories: args.allowedCategories,
        isAdd: args.isAdd,
      );
    },
  );
}

class MgtAreaRouteArgs {
  const MgtAreaRouteArgs({
    this.key,
    this.area,
    required this.categories,
    required this.allServices,
    this.allowedCategories = const [],
    this.isAdd = false,
  });

  final _i34.Key? key;

  final _i35.Area? area;

  final List<_i36.CategoryService> categories;

  final List<_i37.Service> allServices;

  final List<String>? allowedCategories;

  final bool isAdd;

  @override
  String toString() {
    return 'MgtAreaRouteArgs{key: $key, area: $area, categories: $categories, allServices: $allServices, allowedCategories: $allowedCategories, isAdd: $isAdd}';
  }
}

/// generated route for
/// [_i21.MgtHolidayPage]
class MgtHolidayRoute extends _i33.PageRouteInfo<MgtHolidayRouteArgs> {
  MgtHolidayRoute({
    _i34.Key? key,
    _i42.Holiday? holiday,
    bool isAdd = false,
    List<_i33.PageRouteInfo>? children,
  }) : super(
         MgtHolidayRoute.name,
         args: MgtHolidayRouteArgs(key: key, holiday: holiday, isAdd: isAdd),
         initialChildren: children,
       );

  static const String name = 'MgtHolidayRoute';

  static _i33.PageInfo page = _i33.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<MgtHolidayRouteArgs>(
        orElse: () => const MgtHolidayRouteArgs(),
      );
      return _i21.MgtHolidayPage(
        key: args.key,
        holiday: args.holiday,
        isAdd: args.isAdd,
      );
    },
  );
}

class MgtHolidayRouteArgs {
  const MgtHolidayRouteArgs({this.key, this.holiday, this.isAdd = false});

  final _i34.Key? key;

  final _i42.Holiday? holiday;

  final bool isAdd;

  @override
  String toString() {
    return 'MgtHolidayRouteArgs{key: $key, holiday: $holiday, isAdd: $isAdd}';
  }
}

/// generated route for
/// [_i22.MgtHolidayTimePage]
class MgtHolidayTimeRoute extends _i33.PageRouteInfo<MgtHolidayTimeRouteArgs> {
  MgtHolidayTimeRoute({
    _i34.Key? key,
    _i42.Holiday? holiday,
    bool isAdd = false,
    List<_i33.PageRouteInfo>? children,
  }) : super(
         MgtHolidayTimeRoute.name,
         args: MgtHolidayTimeRouteArgs(
           key: key,
           holiday: holiday,
           isAdd: isAdd,
         ),
         initialChildren: children,
       );

  static const String name = 'MgtHolidayTimeRoute';

  static _i33.PageInfo page = _i33.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<MgtHolidayTimeRouteArgs>(
        orElse: () => const MgtHolidayTimeRouteArgs(),
      );
      return _i22.MgtHolidayTimePage(
        key: args.key,
        holiday: args.holiday,
        isAdd: args.isAdd,
      );
    },
  );
}

class MgtHolidayTimeRouteArgs {
  const MgtHolidayTimeRouteArgs({this.key, this.holiday, this.isAdd = false});

  final _i34.Key? key;

  final _i42.Holiday? holiday;

  final bool isAdd;

  @override
  String toString() {
    return 'MgtHolidayTimeRouteArgs{key: $key, holiday: $holiday, isAdd: $isAdd}';
  }
}

/// generated route for
/// [_i23.MgtServicePage]
class MgtServiceRoute extends _i33.PageRouteInfo<MgtServiceRouteArgs> {
  MgtServiceRoute({
    _i34.Key? key,
    required String categoryId,
    _i37.Service? service,
    bool isAdd = false,
    List<_i33.PageRouteInfo>? children,
  }) : super(
         MgtServiceRoute.name,
         args: MgtServiceRouteArgs(
           key: key,
           categoryId: categoryId,
           service: service,
           isAdd: isAdd,
         ),
         initialChildren: children,
       );

  static const String name = 'MgtServiceRoute';

  static _i33.PageInfo page = _i33.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<MgtServiceRouteArgs>();
      return _i23.MgtServicePage(
        key: args.key,
        categoryId: args.categoryId,
        service: args.service,
        isAdd: args.isAdd,
      );
    },
  );
}

class MgtServiceRouteArgs {
  const MgtServiceRouteArgs({
    this.key,
    required this.categoryId,
    this.service,
    this.isAdd = false,
  });

  final _i34.Key? key;

  final String categoryId;

  final _i37.Service? service;

  final bool isAdd;

  @override
  String toString() {
    return 'MgtServiceRouteArgs{key: $key, categoryId: $categoryId, service: $service, isAdd: $isAdd}';
  }
}

/// generated route for
/// [_i24.NotificationPage]
class NotificationRoute extends _i33.PageRouteInfo<void> {
  const NotificationRoute({List<_i33.PageRouteInfo>? children})
    : super(NotificationRoute.name, initialChildren: children);

  static const String name = 'NotificationRoute';

  static _i33.PageInfo page = _i33.PageInfo(
    name,
    builder: (data) {
      return const _i24.NotificationPage();
    },
  );
}

/// generated route for
/// [_i25.ProfilePage]
class ProfileRoute extends _i33.PageRouteInfo<void> {
  const ProfileRoute({List<_i33.PageRouteInfo>? children})
    : super(ProfileRoute.name, initialChildren: children);

  static const String name = 'ProfileRoute';

  static _i33.PageInfo page = _i33.PageInfo(
    name,
    builder: (data) {
      return const _i25.ProfilePage();
    },
  );
}

/// generated route for
/// [_i26.SchedulePage]
class ScheduleRoute extends _i33.PageRouteInfo<ScheduleRouteArgs> {
  ScheduleRoute({
    _i34.Key? key,
    required List<_i35.Area> areas,
    required List<_i36.CategoryService> categories,
    List<_i33.PageRouteInfo>? children,
  }) : super(
         ScheduleRoute.name,
         args: ScheduleRouteArgs(
           key: key,
           areas: areas,
           categories: categories,
         ),
         initialChildren: children,
       );

  static const String name = 'ScheduleRoute';

  static _i33.PageInfo page = _i33.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<ScheduleRouteArgs>();
      return _i26.SchedulePage(
        key: args.key,
        areas: args.areas,
        categories: args.categories,
      );
    },
  );
}

class ScheduleRouteArgs {
  const ScheduleRouteArgs({
    this.key,
    required this.areas,
    required this.categories,
  });

  final _i34.Key? key;

  final List<_i35.Area> areas;

  final List<_i36.CategoryService> categories;

  @override
  String toString() {
    return 'ScheduleRouteArgs{key: $key, areas: $areas, categories: $categories}';
  }
}

/// generated route for
/// [_i27.ScheduleShopPage]
class ScheduleShopRoute extends _i33.PageRouteInfo<void> {
  const ScheduleShopRoute({List<_i33.PageRouteInfo>? children})
    : super(ScheduleShopRoute.name, initialChildren: children);

  static const String name = 'ScheduleShopRoute';

  static _i33.PageInfo page = _i33.PageInfo(
    name,
    builder: (data) {
      return const _i27.ScheduleShopPage();
    },
  );
}

/// generated route for
/// [_i28.ServicePage]
class ServiceRoute extends _i33.PageRouteInfo<void> {
  const ServiceRoute({List<_i33.PageRouteInfo>? children})
    : super(ServiceRoute.name, initialChildren: children);

  static const String name = 'ServiceRoute';

  static _i33.PageInfo page = _i33.PageInfo(
    name,
    builder: (data) {
      return const _i28.ServicePage();
    },
  );
}

/// generated route for
/// [_i29.SettingPage]
class SettingRoute extends _i33.PageRouteInfo<void> {
  const SettingRoute({List<_i33.PageRouteInfo>? children})
    : super(SettingRoute.name, initialChildren: children);

  static const String name = 'SettingRoute';

  static _i33.PageInfo page = _i33.PageInfo(
    name,
    builder: (data) {
      return const _i29.SettingPage();
    },
  );
}

/// generated route for
/// [_i30.SettingWrapperPage]
class SettingWrapperRoute extends _i33.PageRouteInfo<void> {
  const SettingWrapperRoute({List<_i33.PageRouteInfo>? children})
    : super(SettingWrapperRoute.name, initialChildren: children);

  static const String name = 'SettingWrapperRoute';

  static _i33.PageInfo page = _i33.PageInfo(
    name,
    builder: (data) {
      return _i33.WrappedRoute(child: const _i30.SettingWrapperPage());
    },
  );
}

/// generated route for
/// [_i31.ShopPage]
class ShopRoute extends _i33.PageRouteInfo<ShopRouteArgs> {
  ShopRoute({
    _i34.Key? key,
    _i41.Shop? shop,
    List<_i33.PageRouteInfo>? children,
  }) : super(
         ShopRoute.name,
         args: ShopRouteArgs(key: key, shop: shop),
         initialChildren: children,
       );

  static const String name = 'ShopRoute';

  static _i33.PageInfo page = _i33.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<ShopRouteArgs>(
        orElse: () => const ShopRouteArgs(),
      );
      return _i31.ShopPage(key: args.key, shop: args.shop);
    },
  );
}

class ShopRouteArgs {
  const ShopRouteArgs({this.key, this.shop});

  final _i34.Key? key;

  final _i41.Shop? shop;

  @override
  String toString() {
    return 'ShopRouteArgs{key: $key, shop: $shop}';
  }
}

/// generated route for
/// [_i32.TransactionHistoryPage]
class TransactionHistoryRoute
    extends _i33.PageRouteInfo<TransactionHistoryRouteArgs> {
  TransactionHistoryRoute({
    _i34.Key? key,
    required String userId,
    List<_i33.PageRouteInfo>? children,
  }) : super(
         TransactionHistoryRoute.name,
         args: TransactionHistoryRouteArgs(key: key, userId: userId),
         initialChildren: children,
       );

  static const String name = 'TransactionHistoryRoute';

  static _i33.PageInfo page = _i33.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<TransactionHistoryRouteArgs>();
      return _i32.TransactionHistoryPage(key: args.key, userId: args.userId);
    },
  );
}

class TransactionHistoryRouteArgs {
  const TransactionHistoryRouteArgs({this.key, required this.userId});

  final _i34.Key? key;

  final String userId;

  @override
  String toString() {
    return 'TransactionHistoryRouteArgs{key: $key, userId: $userId}';
  }
}
