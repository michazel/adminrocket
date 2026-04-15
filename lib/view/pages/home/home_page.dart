import 'dart:async';
import 'dart:math' as math;

import 'package:adminrocket/core/app_lifecycle_observer.dart';
import 'package:adminrocket/core/app_route/app_route.gr.dart';
import 'package:adminrocket/core/custom/custom_colors.dart';
import 'package:adminrocket/core/custom/custom_svg.dart';
import 'package:adminrocket/core/ext.dart';
import 'package:adminrocket/core/role_manager.dart';
import 'package:adminrocket/core/util.dart';
import 'package:adminrocket/core/util/util_excel.dart';
import 'package:adminrocket/model/appt/appt.dart';
import 'package:adminrocket/model/holiday/holiday.dart';
import 'package:adminrocket/model/local_notification/local_notification.dart';
import 'package:adminrocket/model/schedule/schedule.dart';
import 'package:adminrocket/model/shop/shop.dart';
import 'package:adminrocket/model/stock/stock.dart';
import 'package:adminrocket/model/user/user.dart';
import 'package:adminrocket/view/blocs/appointment/appointment_bloc.dart';
import 'package:adminrocket/view/blocs/filter/filter_bloc.dart';
import 'package:adminrocket/view/blocs/getter/getter_bloc.dart';
import 'package:adminrocket/view/blocs/notification/notification_bloc.dart';
import 'package:adminrocket/view/blocs/service/service_bloc.dart';
import 'package:adminrocket/view/blocs/setting/setting_bloc.dart';
import 'package:adminrocket/view/blocs/stock/stock_bloc.dart';
import 'package:adminrocket/view/widgets/calendar/calendar_fusion.dart';
import 'package:adminrocket/view/widgets/addition/status.dart';
import 'package:adminrocket/view/widgets/buttons/btn.dart';
import 'package:adminrocket/view/widgets/clipper/curve_cut.dart';
import 'package:adminrocket/view/widgets/containers/container_stock.dart';
import 'package:adminrocket/view/widgets/containers/container_transaction.dart';
import 'package:adminrocket/view/widgets/overlays/show_alert.dart';
import 'package:auto_route/auto_route.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:custom_refresh_indicator/custom_refresh_indicator.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:intl/intl.dart';

@RoutePage()
class HomePage extends StatefulWidget {
  final ValueNotifier<bool> isLockSwipe;

  const HomePage({
    super.key,
    required this.isLockSwipe
  });

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final ValueNotifier<bool> isExport = ValueNotifier(false);
  final DateTime now = DateTime.now();
  late final AppLifecycleObserver _lifecycleObserver;

  @override
  void initState() {
    final bloc = context.read<AppointmentBloc>();

    // load pertama kali
    bloc.add(const AppointmentEvent.onStarted());

    // observer resume
    _lifecycleObserver = AppLifecycleObserver(bloc);
  
    super.initState();
  }

  @override
  void dispose() {
    isExport.dispose();
    widget.isLockSwipe.dispose();
    _lifecycleObserver.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Color.fromRGBO(0, 0, 0, 0),
        systemNavigationBarColor: Colors.white,
        statusBarIconBrightness: Brightness.dark,
      ),
      child: BlocListener<SettingBloc, SettingState>(
        listener: (context, state) {
          if (state.status == StatusNow.successLoad && state.user != null) {
            context.read<NotificationBloc>().add(
              NotificationEvent.onStarted(
                userId: state.user!.id!,
                role: state.user!.role,
              ),
            );
          }
        },
        child: SafeArea(
          child: CustomMaterialIndicator(
            onRefresh: () async {
              final keycloakId = context.read<SettingBloc>().state.user?.keycloakId;
              final c1 = Completer<void>();
              final c2 = Completer<void>();
              final c3 = Completer<void>();
              final c4 = Completer<void>();

              context.read<StockBloc>().add(StockEvent.onLoadAndWait(
                completer: c1
              ));

              context.read<ServiceBloc>().add(ServiceEvent.onLoadAndWait(
                completer: c2
              ));

              context.read<SettingBloc>().add(SettingEvent.onLoadAndWait(
                completer: c3,
                keycloakId: keycloakId ?? ''
              ));

              context.read<GetterBloc>().add(GetterEvent.onLoadAndWait(
                completer: c4
              ));

              await Future.delayed(const Duration(seconds: 2));
            },
            indicatorBuilder: (context, controller) {
              return Padding(
                padding: const EdgeInsets.all(12.0),
                child: CircularProgressIndicator(
                  color: Colors.redAccent,
                  value: controller.state.isLoading ? null : math.min(controller.value, 1.0),
                ),
              );
            },
            child: ScrollConfiguration(
              behavior: const ScrollBehavior().copyWith(overscroll: false),
              child: SingleChildScrollView(
                child: Stack(
                  children: [
                    Column(
                      children: [
                        16.height16,
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                          child: BlocSelector<SettingBloc, SettingState, User?>(
                            selector: (state) => state.user,
                            builder: (_, user) => BlocSelector<NotificationBloc, NotificationState, List<LocalNotification>>(
                              selector: (state) => state.notifications,
                              builder: (_, notifications) {
                                final readCount = notifications.where((n) => (n.isRead ?? false) == false).length;

                                return Row(
                                  children: [
                                    Container(  
                                      height: 35,
                                      width: 35,
                                      decoration: const BoxDecoration(
                                        shape: BoxShape.circle
                                      ),
                                      child: user?.pictureUrl == null ? const SizedBox.shrink() : ClipOval(
                                        child: CachedNetworkImage(
                                          imageUrl: user?.pictureUrl ?? '',
                                          fit: BoxFit.cover,
                                        ),
                                      ),
                                    ),
                                    0.width8,
                                    Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        SizedBox(
                                          width: MediaQuery.of(context).size.width / 3,
                                          child: BlocSelector<SettingBloc, SettingState, User?>(
                                            selector: (state) => state.user,
                                            builder: (_, user) => Text(
                                              user?.name ?? '',
                                              style: const TextStyle(
                                                fontSize: 14,
                                                color: Colors.black,
                                                fontWeight: FontWeight.w600,
                                              ),
                                              overflow: TextOverflow.ellipsis,
                                              maxLines: 1,
                                            ),
                                          ),
                                        ),
                                        Text(
                                          user?.role ?? '',
                                          style: const TextStyle(
                                            fontSize: 11,
                                            color: CustomColors.grey,
                                            fontWeight: FontWeight.normal,
                                          ),
                                          overflow: TextOverflow.ellipsis,
                                          maxLines: 1,
                                        ),
                                      ],
                                    ),
                                    const Spacer(),
                                    0.width4,
                                    GestureDetector(
                                      onTap: () {
                                        context.pushRoute(const NotificationRoute());
                                      },
                                      child: Stack(
                                        clipBehavior: Clip.none,
                                        children: [
                                          Container(
                                            width: 35,
                                            height: 35,
                                            decoration: BoxDecoration(
                                              borderRadius: BorderRadius.circular(8),
                                              color: CustomColors.primaryColor
                                            ),
                                            child: Center(
                                              child: SvgPicture.asset(
                                                CustomSvg.bell,
                                                width: 14,
                                                height: 14,
                                              ),
                                            ),
                                          ),
                                          if(readCount != 0) Positioned(
                                            right: -4,
                                            top: -4,
                                            child: Container(  
                                              height: 15,
                                              width: 15,
                                              decoration: BoxDecoration(
                                                border: Border.all(
                                                  color: CustomColors.primaryColor,
                                                  width: 0.5
                                                ),
                                                color: Colors.white,
                                                shape: BoxShape.circle
                                              ),
                                              child: Center(  
                                                child: Text(  
                                                  readCount.toString(),
                                                  style: const TextStyle(  
                                                    color: CustomColors.primaryColor,
                                                    fontSize: 11,
                                                    fontWeight: FontWeight.bold
                                                  )
                                                ),
                                              )
                                            ),
                                          )
                                        ],
                                      ),
                                    ),
                                  ],
                                );
                              }
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(top: 20),
                          child: Container(  
                            height: 150,
                            width: MediaQuery.of(context).size.width - 24,
                            decoration: const BoxDecoration(
                              gradient: LinearGradient(
                                begin: Alignment.bottomLeft,
                                end: Alignment.topRight, 
                                colors: [
                                  CustomColors.primaryColor,
                                  Color.fromRGBO(200, 24, 29, 1),
                                  Color.fromRGBO(135, 16, 20, 1)
                                ],
                                stops: [
                                  0.0,
                                  0.46,
                                  1.0,
                                ],
                              ),
                              borderRadius: BorderRadius.only(
                                topLeft: Radius.circular(20),
                                topRight: Radius.circular(20)
                              )
                            ),
                            child: BlocSelector<AppointmentBloc, AppointmentState, List<Appt>>(
                              selector: (state) => state.appts,
                              builder: (_, appts) {
                                final yesterday = now.subtract(const Duration(days: 1));
                                final todayAppts = appts.where((appt) {
                                  final slotDate = parseSlotKeyDate(appt.slotKeys!.first);

                                  if (appt.statusPayment != 'settlement') return false;
                                  if (slotDate == null || !slotDate.isSameDate(now)) return false;
                                  if (appt.createdAt == null) return false;

                                  return true;
                                }).toList();

                                final totalPrice = todayAppts.fold<int>(  
                                  0,
                                  (sum, appt) => sum + (appt.totalPrice ?? 0),
                                );
                                final yesterdayAppts = appts.where((appt) {
                                  final date = appt.createdAt;
                                  if (date == null) return false;
                                  return date.year == yesterday.year &&
                                        date.month == yesterday.month &&
                                        date.day == yesterday.day;
                                }).toList();
              
                                // Hitung keramaian
                                final todayCount = todayAppts.length;
                                final yesterdayCount = yesterdayAppts.length;
                                double crowdPercent = 0;
              
                                if (yesterdayCount > 0) {
                                  crowdPercent = ((todayCount - yesterdayCount) / yesterdayCount) * 100;
                                } else if (todayCount > 0) {
                                  crowdPercent = 100; // kalau kemarin 0 dan hari ini ada appt
                                }
              
                                // Format teks
                                final crowdText = crowdPercent >= 0 ? 'lebih ramai dari kemarin' : 'lebih sepi dari kemarin';
                                final crowdDisplay = '${crowdPercent.abs().toStringAsFixed(0)}%';
              
                                return Stack(  
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.all(24),
                                      child: Row(  
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          Column(  
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            mainAxisAlignment: MainAxisAlignment.center,
                                            children: [
                                              const Text(  
                                                'Pendapat Harian',
                                                style: TextStyle(  
                                                  fontSize: 14,
                                                  fontWeight: FontWeight.normal,
                                                  color: Colors.white
                                                )
                                              ),
                                              0.height12,
                                              Text(  
                                                "Rp ${NumberFormat.decimalPattern('id').format(totalPrice)}",
                                                style: const TextStyle(  
                                                  color: Colors.white,
                                                  fontWeight: FontWeight.bold,
                                                  fontSize: 18
                                                )
                                              ),
                                              if(RoleManager().isOwner()) 0.height12,
                                              if(RoleManager().isOwner()) Text.rich(  
                                                TextSpan(  
                                                  children: [
                                                    const TextSpan(  
                                                      text: 'Jumlah Pesanan ',
                                                      style: TextStyle(
                                                        color: Colors.white,
                                                        fontSize: 14,
                                                        fontWeight: FontWeight.normal
                                                      )
                                                    ),
                                                    TextSpan(  
                                                      text: todayAppts.length.toString(),
                                                      style: const TextStyle(
                                                        color: Colors.white,
                                                        fontSize: 14,
                                                        fontWeight: FontWeight.bold
                                                      )
                                                    ),
                                                  ]
                                                )
                                              )
                                            ],
                                          ),
                                          Column(  
                                            crossAxisAlignment: CrossAxisAlignment.center,
                                            mainAxisAlignment: MainAxisAlignment.center,
                                            children: [
                                              if(RoleManager().isOwner()) ValueListenableBuilder(
                                                valueListenable: isExport,
                                                builder: (_, val,child) => GestureDetector(
                                                  onTap: val ? null : () async {
                                                    if(todayAppts.isEmpty) {
                                                      showAlert(
                                                        context, 
                                                        title: 'Perhatian', 
                                                        content: 'Hari ini belum ada transaksi'
                                                      );
                                                      return;
                                                    }
                      
                                                    isExport.value = true;
                                                    await exportAppt(appts);
                                                    isExport.value = false;
                                                  },
                                                  child: Container(
                                                    height: 40,
                                                    width: 40,
                                                    decoration: const BoxDecoration(
                                                      color: Colors.white,
                                                      shape: BoxShape.circle
                                                    ),
                                                    child: val ? const Center( 
                                                      child: SizedBox(
                                                        height: 22,
                                                        width: 22,
                                                        child: CircularProgressIndicator(),
                                                      )
                                                    ) : Center(  
                                                      child: SvgPicture.asset(
                                                        CustomSvg.download,
                                                        height: 22,
                                                        width: 22,
                                                      )
                                                    )
                                                  ),
                                                ),
                                              ),
                                              if(RoleManager().isAdmin()) const Text(  
                                                'Jumlah Pesanan',
                                                style: TextStyle(  
                                                  color: Colors.white,
                                                  fontSize: 14,
                                                  fontWeight: FontWeight.w200
                                                )
                                              ),
                                              if(RoleManager().isOwner()) 0.height4,
                                              if(RoleManager().isAdmin()) 0.height12,
                                              if(RoleManager().isOwner()) const Text(  
                                                'Laporan',
                                                style: TextStyle(  
                                                  fontSize: 12,
                                                  fontWeight: FontWeight.normal,
                                                  color: Colors.white
                                                )
                                              ),
                                              if(RoleManager().isAdmin()) Text(  
                                                todayAppts.length.toString(),
                                                style: const TextStyle(  
                                                  color: Colors.white,
                                                  fontSize: 18,
                                                  fontWeight: FontWeight.bold
                                                )
                                              )
                                            ],
                                          )
                                        ],
                                      ),
                                    ),
                                    Transform.translate(
                                      offset: const Offset(0, 125),
                                      child: ClipRRect(
                                        borderRadius: const BorderRadius.only(
                                          topLeft: Radius.circular(20),
                                          topRight: Radius.circular(20)
                                        ),
                                        child: PhysicalShape(
                                          clipper: const CurveCut(curve: 20),
                                          elevation: 8,
                                          color: Colors.white,
                                          shadowColor: Colors.black.withValues(alpha: 0.3),
                                          child: ClipPath(
                                            clipper: const CurveCut(curve: 20),
                                            child: Container(  
                                              height: 70,
                                              width: MediaQuery.of(context).size.width - 24,
                                              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
                                              decoration: const BoxDecoration(
                                                color: Colors.white,
                                                borderRadius: BorderRadius.only(
                                                  topLeft: Radius.circular(20),
                                                  topRight: Radius.circular(20)
                                                ),
                                              ),
                                              child: Row(  
                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                children: [
                                                  SvgPicture.asset(
                                                    CustomSvg.chart,
                                                    width: 22,
                                                    height: 22,
                                                  ),
                                                  0.width8,
                                                  Text.rich(
                                                    TextSpan(  
                                                      children: [
                                                        TextSpan(  
                                                          text: '$crowdDisplay ',
                                                          style: const TextStyle(  
                                                            color: CustomColors.green,
                                                            fontSize: 12,
                                                            fontWeight: FontWeight.bold
                                                          )
                                                        ),
                                                        TextSpan(
                                                          text: crowdText,
                                                          style: const TextStyle(  
                                                            fontSize: 12,
                                                            color: Colors.black,
                                                            fontWeight: FontWeight.normal
                                                          )
                                                        )
                                                      ]
                                                    )
                                                  ),
                                                  const Spacer(flex: 1),
                                                  SvgPicture.asset(
                                                    CustomSvg.arrowRight,
                                                    width: 22,
                                                    height: 22,
                                                  )
                                                ],
                                              )
                                            ),
                                          ),
                                        ),
                                      ),
                                    )
                                  ],
                                );
                              }
                            )
                          ),
                        ),
                        const SizedBox(height: 56),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                          child: Row(  
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Text(  
                                'Jadwal Booking',
                                style: TextStyle(  
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600
                                ),
                              ),
                              const Spacer(flex: 1),
                              BlocSelector<SettingBloc, SettingState, List<Schedule>>(
                                selector: (state) => state.schedules,
                                builder: (_, schedules) => BlocSelector<SettingBloc, SettingState, List<Holiday>>(
                                  selector: (state) => state.holidays,
                                  builder: (_, holidays) {
                                    return Status(
                                      holidays: holidays,
                                      schedules: schedules,
                                    );
                                  }
                                ),
                              )
                            ]
                          ),
                        ),
                        0.height20,
                        CalendarFusion(
                          onSwipeLockChanged: (value) {
                            widget.isLockSwipe.value = value;
                          },
                          home: true,
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                          child: SizedBox(
                            height: 95,
                            child: Row(  
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                if(RoleManager().isAdmin()) Column(
                                  crossAxisAlignment: CrossAxisAlignment.center,  
                                  children: [
                                    GestureDetector(
                                      onTap: () {
                                        context.pushRoute(AppointmentRoute(
                                          areas: context.read<ServiceBloc>().state.areas,
                                          categories: context.read<ServiceBloc>().state.categories,
                                          services: context.read<ServiceBloc>().state.services
                                        )).whenComplete(() {
                                          if(context.mounted) {
                                            context.read<AppointmentBloc>().add(const AppointmentEvent.onResetForm());
                                          }
                                        });
                                      },
                                      child: Container(  
                                        height: 60,
                                        width: 60,
                                        decoration: BoxDecoration(
                                          color: const Color.fromRGBO(229, 231, 235, 1),
                                          borderRadius: BorderRadius.circular(12)
                                        ),
                                        child: const Center(  
                                          child: Text(  
                                            'K',
                                            style: TextStyle(  
                                              color: Colors.black,
                                              fontSize: 14,
                                              fontWeight: FontWeight.bold
                                            )
                                          )
                                        )
                                      ),
                                    ),
                                    const SizedBox(
                                      width: 75,
                                      child: Text(  
                                        'Kasir',
                                        style: TextStyle(  
                                          fontSize: 12,
                                          color: Colors.black,
                                          fontWeight: FontWeight.normal
                                        ),
                                        textAlign: TextAlign.center,
                                      ),
                                    )
                                  ],
                                ),
                                if(RoleManager().isOwner()) Column(
                                  crossAxisAlignment: CrossAxisAlignment.center,  
                                  children: [
                                    GestureDetector(
                                      onTap: () {
                                        context.pushRoute(const EmployeeRoute());
                                      },
                                      child: Container(  
                                        height: 60,
                                        width: 60,
                                        decoration: BoxDecoration(
                                          color: const Color.fromRGBO(229, 231, 235, 1),
                                          borderRadius: BorderRadius.circular(12)
                                        ),
                                        child: const Center(  
                                          child: Text(  
                                            'K',
                                            style: TextStyle(  
                                              color: Colors.black,
                                              fontSize: 14,
                                              fontWeight: FontWeight.bold
                                            )
                                          )
                                        )
                                      ),
                                    ),
                                    const SizedBox(
                                      width: 75,
                                      child: Text(  
                                        'Karyawan',
                                        style: TextStyle(  
                                          fontSize: 12,
                                          color: Colors.black,
                                          fontWeight: FontWeight.normal
                                        ),
                                        textAlign: TextAlign.center,
                                      ),
                                    )
                                  ],
                                ),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.center,  
                                  children: [
                                    GestureDetector(
                                      onTap: () {
                                        context.pushRoute(const CustomerRoute()).whenComplete(() {
                                          if(context.mounted) {
                                            context.read<GetterBloc>().add(const GetterEvent.onSearchUser(query: ''));
                                          }
                                        });
                                      },
                                      child: Container(  
                                        height: 60,
                                        width: 60,
                                        decoration: BoxDecoration(
                                          color: const Color.fromRGBO(229, 231, 235, 1),
                                          borderRadius: BorderRadius.circular(12)
                                        ),
                                        child: const Center(  
                                          child: Text(  
                                            'P',
                                            style: TextStyle(  
                                              color: Colors.black,
                                              fontSize: 14,
                                              fontWeight: FontWeight.bold
                                            )
                                          )
                                        )
                                      ),
                                    ),
                                    const SizedBox(
                                      width: 75,
                                      child: Text(  
                                        'Pelanggan',
                                        style: TextStyle(  
                                          fontSize: 12,
                                          color: Colors.black,
                                          fontWeight: FontWeight.normal
                                        ),
                                        textAlign: TextAlign.center,
                                      ),
                                    )
                                  ],
                                ),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.center,  
                                  children: [
                                    GestureDetector(
                                      onTap: () {
                                        context.pushRoute(const ServiceRoute()).whenComplete(() {
                                          if(context.mounted) {
                                            context.read<ServiceBloc>().add(const ServiceEvent.onResetIds());
                                          }
                                        });
                                      },
                                      child: Container(  
                                        height: 60,
                                        width: 60,
                                        decoration: BoxDecoration(
                                          color: const Color.fromRGBO(229, 231, 235, 1),
                                          borderRadius: BorderRadius.circular(12)
                                        ),
                                        child: Center(  
                                          child: Text(  
                                            (RoleManager().isOwner()) ? 'ML' : 'DH',
                                            style: const TextStyle(  
                                              color: Colors.black,
                                              fontSize: 14,
                                              fontWeight: FontWeight.bold
                                            )
                                          )
                                        )
                                      ),
                                    ),
                                    SizedBox(
                                      width: 75,
                                      child: Text(  
                                        (RoleManager().isOwner()) ? 'Manajement Layanan' : 'Daftar Harga',
                                        style: const TextStyle(  
                                          fontSize: 12,
                                          color: Colors.black,
                                          fontWeight: FontWeight.normal
                                        ),
                                        textAlign: TextAlign.center,
                                      ),
                                    )
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                        0.height20,
                        Container(  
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
                                    'Pesanan',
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
                                      context.pushRoute(const AllTransactionRoute()).whenComplete(() {
                                        if(context.mounted) {
                                          context.read<AppointmentBloc>().add(const AppointmentEvent.onSearchUser(
                                            query: '', 
                                            users: []
                                          ));

                                          context.read<FilterBloc>().add(const FilterEvent.onReset());
                                        }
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
                                        .where((a) => a.statusAppt == 'Dalam Process')
                                        .where((a) => parseSlotKeyDate(a.slotKeys!.first)?.isSameDate(now) ?? false)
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
                        0.height20,
                        Container(  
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
                                    'Stock Bahan & Barang',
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
                                      context.pushRoute(const AllStockRoute());
                                    }, 
                                    text: 'Lihat semua',
                                  )
                                ],
                              ),
                              0.height20,
                              BlocSelector<StockBloc, StockState, List<Stock>>(
                                selector: (state) => state.stocks,
                                builder: (_, stocks) {
                                  return Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: stocks
                                      .take(3)
                                      .map((entry) {
                                      return ContainerStock(  
                                        stock: entry,
                                        readOnly: RoleManager().isAdmin(),
                                      );
                                    }).toList(),
                                  );
                                },
                              )
                            ],
                          )
                        ), 
                        0.height12
                      ],
                    ),
                    Transform.translate(
                      offset: const Offset(0, 125 + 56 + 16),
                      child: GestureDetector(
                        onTap: () {
                          context.pushRoute(const FinanceRoute());
                        },
                        child: ClipPath(
                          clipper: const CurveCut(curve: 20),
                          child: Container(  
                            height: 70,
                            width: MediaQuery.of(context).size.width - 24,
                            color: Colors.transparent
                          ),
                        ),
                      ),
                    )
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}