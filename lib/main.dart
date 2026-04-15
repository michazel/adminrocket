import 'dart:ui';

import 'package:adminrocket/core/app_route/app_route.dart';
import 'package:adminrocket/core/custom/custom_colors.dart';
import 'package:adminrocket/core/notification/firebase_messaging_service.dart';
import 'package:adminrocket/core/injection/injection.dart';
import 'package:adminrocket/core/notification/local_notifications_service.dart';
import 'package:adminrocket/firebase_options.dart';
import 'package:adminrocket/model/appt/appt_hive.dart';
import 'package:adminrocket/model/area/area_hive.dart';
import 'package:adminrocket/model/car/car_hive.dart';
import 'package:adminrocket/model/category_service/category_service_hive.dart';
import 'package:adminrocket/model/holiday/holiday_hive.dart';
import 'package:adminrocket/model/local_notification/local_notification_hive.dart';
import 'package:adminrocket/model/schedule/schedule_hive.dart';
import 'package:adminrocket/model/service/service_hive.dart';
import 'package:adminrocket/model/shop/shop_hive.dart';
import 'package:adminrocket/model/stock/stock_hive.dart';
import 'package:adminrocket/model/user/user_hive.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:hive_flutter/hive_flutter.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  FlutterError.onError = FirebaseCrashlytics.instance.recordFlutterFatalError;

  PlatformDispatcher.instance.onError = (error, stack) {
    FirebaseCrashlytics.instance.recordError(error, stack, fatal: true);
    return true;
  };

  await Hive.initFlutter();
  Hive.registerAdapter(UserHiveAdapter());
  Hive.registerAdapter(ShopHiveAdapter());
  Hive.registerAdapter(ScheduleHiveAdapter());
  Hive.registerAdapter(HolidayHiveAdapter());
  Hive.registerAdapter(CategoryServiceHiveAdapter());
  Hive.registerAdapter(ServiceHiveAdapter());
  Hive.registerAdapter(AreaHiveAdapter());
  Hive.registerAdapter(CarHiveAdapter());
  Hive.registerAdapter(ApptHiveAdapter());
  Hive.registerAdapter(StockHiveAdapter());
  Hive.registerAdapter(LocalNotificationHiveAdapter());

  configureDependencies();

  final localNotificationsService = LocalNotificationsService.instance();
  await localNotificationsService.init();

  final firebaseMessagingService = FirebaseMessagingService.instance();
  await firebaseMessagingService.init(localNotificationsService: localNotificationsService);

  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  static final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();
  final appRouter = AppRouter(navigatorKey: MyApp.navigatorKey);

  MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(  
      debugShowCheckedModeBanner: false,
      routerConfig: appRouter.config(),
      locale: const Locale('id', 'ID'),
      supportedLocales: const [
        Locale('id', 'ID'),
        Locale('en', 'US'),
      ],
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      theme: ThemeData(
        fontFamily: 'Inter',
        colorScheme:const ColorScheme.light(
          primary: CustomColors.primaryColor,
          onPrimary: Colors.white,
          onSurface: Colors.black,
        ),
        inputDecorationTheme: InputDecorationTheme(
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: const BorderSide(
              color: CustomColors.grey,
              width: 1
            ),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: const BorderSide(
              color: CustomColors.grey,
              width: 1
            ),
          ),
        ),
        textSelectionTheme: const TextSelectionThemeData(
          cursorColor: Color.fromRGBO(237, 28, 25, 1),
          selectionColor: Color.fromRGBO(237, 28, 35, 0.3),
          selectionHandleColor: Color.fromRGBO(237, 28, 25, 1),
        ),
      ),
    );
  }
}