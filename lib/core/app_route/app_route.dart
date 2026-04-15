import 'package:adminrocket/core/app_route/app_route.gr.dart';
import 'package:adminrocket/core/app_route/role_guard.dart';
import 'package:auto_route/auto_route.dart';

@AutoRouterConfig(replaceInRouteName: 'Page,Route')
class AppRouter extends RootStackRouter{
  final roleGuard = RoleGuard();

  AppRouter({
    super.navigatorKey,
  });

  @override
  List<AutoRoute> get routes => [
    AutoRoute(  
      page: AuthWrapperRoute.page,
      path: '/auth',
      initial: true,
      children: [
        AutoRoute(  
          page: AuthRoute.page,
          path: '',
          initial: true
        ),
        AutoRoute(  
          page: FinishedAccountRoute.page,
          path: 'finish_account'
        ),
        AutoRoute(  
          page: AddProfileRoute.page,
          path: 'profile',
          meta: const {
            'title': 'Profile',
            'never_scroll_pyhsic': true,
            'leading': true,
            'title_center': true
          },
        ),
      ]
    ),
    AutoRoute(  
      page: DashboardWrapperRoute.page,
      path: '/dashboard',
      guards: [roleGuard],
      children: [
        AutoRoute(  
          initial: true,
          page: DashboardRoute.page,
          path: '',
          children: [
            AutoRoute(  
              page: HomeWrapperRoute.page,
              path: 'home',
              children: [
                AutoRoute(  
                  initial: true,
                  page: HomeRoute.page,
                  path: '',
                  meta: const {
                    'footer': true,
                  },
                ),
                AutoRoute(  
                  page: NotificationRoute.page,
                  path: 'notification',
                  meta: const {
                    'title': 'notifikasi',
                    'never_scroll_pyhsic': true,
                    'leading': true,
                    'title_center': true,
                  }
                ),
                AutoRoute(  
                  page: DetailTransactionRoute.page,
                  path: 'detail_transaksi',
                  meta: const {
                    'never_scroll_pyhsic': true,
                  }
                ),
                AutoRoute(  
                  page: AllTransactionRoute.page,
                  path: 'transaksi',
                  meta: const {
                    'never_scroll_pyhsic': true,
                  }
                ),
                AutoRoute(  
                  page: TransactionHistoryRoute.page,
                  path: 'history',
                  meta: const {
                    'never_scroll_pyhsic': true,
                    'filter': true
                  }
                ),
                AutoRoute(  
                  page: CustomerRoute.page,
                  path: 'pelanggan',
                  meta: const {
                    'title': 'pelanggan',
                    'never_scroll_pyhsic': true,
                    'leading': true,
                    'title_center': true,
                  }
                ),
                AutoRoute(  
                  page: ScheduleRoute.page,
                  path: 'schedule',
                  meta: const {
                    'title': 'Jadwal Booking',
                    'never_scroll_pyhsic': true,
                    'leading': true,
                    'title_center': true,
                  }
                ),
                AutoRoute(  
                  page: AppointmentRoute.page,
                  path: 'appointment',
                  meta: const {
                    'title': 'Booking',
                    'never_scroll_pyhsic': true,
                    'leading': true,
                    'title_center': true,
                  }
                ),
                AutoRoute(  
                  page: CheckoutRoute.page,
                  path: 'checkout',
                  meta: const {
                    'title': 'Checkout',
                    'never_scroll_pyhsic': true,
                    'leading': true,
                    'title_center': true,
                  }
                ),
                AutoRoute(  
                  page: ServiceRoute.page,
                  path: 'service',
                  meta: const {
                    'title': 'Manajemen Layanan',
                    'never_scroll_pyhsic': true,
                    'leading': true,
                    'title_center': true,
                  }
                ),
                AutoRoute(  
                  page: FinanceRoute.page,
                  path: 'finance',
                  meta: const {
                    'never_scroll_pyhsic': true,
                  }
                ),
                AutoRoute(  
                  page: AllStockRoute.page,
                  path: 'stock',
                  meta: const {
                    'title': 'Stock Bahan & Barang',
                    'never_scroll_pyhsic': true,
                    'leading': true,
                    'title_center': true,
                  }
                ),
                AutoRoute(  
                  page: DetailCustomerRoute.page,
                  path: 'detail_profile',
                  meta: const {
                    'title': 'Detail Profile',
                    'never_scroll_pyhsic': true,
                    'leading': true,
                    'title_center': true,
                  }
                ),
                AutoRoute(  
                  page: EmployeeRoute.page,
                  path: 'employee',
                  meta: const {
                    'title': 'Karyawan',
                    'never_scroll_pyhsic': true,
                    'leading': true,
                    'title_center': true,
                  }
                ),
                AutoRoute(  
                  page: AddFinanceRoute.page,
                  path: 'add_finance',
                  meta: const {
                    'never_scroll_pyhsic': true,
                  }
                ),
                AutoRoute(  
                  page: DetailEditFinanceRoute.page,
                  path: 'detail_edit_finance',
                  meta: const {
                    'never_scroll_pyhsic': true,
                  }
                ),
                AutoRoute(  
                  page: MgtAreaRoute.page,
                  path: 'mgt_area',
                  meta: const {
                    'title': 'Kelola Area',
                    'never_scroll_pyhsic': true,
                    'leading': true,
                    'title_center': true
                  }
                ),
                AutoRoute(  
                  page: MgtServiceRoute.page,
                  path: 'mgt_service',
                  meta: const {
                    'title': 'Kelola Layanan',
                    'never_scroll_pyhsic': true,
                    'leading': true,
                    'title_center': true
                  }
                ),
              ]
            ),
            AutoRoute(  
              path: 'setting',
              page: SettingWrapperRoute.page,
              children: [
                AutoRoute(  
                  page: SettingRoute.page,
                  path: '',
                  initial: true,
                  meta: const {
                    'footer': true
                  }
                ),
                AutoRoute(  
                  page: ProfileRoute.page,
                  path: 'profile',
                  meta: const {
                    'title': 'Profile',
                    'never_scroll_pyhsic': true,
                    'leading': true,
                    'title_center': true
                  },
                ),
                AutoRoute(  
                  page: ShopRoute.page,
                  path: 'shop',
                  meta: const {
                    'title': 'Profil & Alamat Bisnis',
                    'never_scroll_pyhsic': true,
                    'leading': true,
                    'title_center': true
                  }
                ),
                AutoRoute(  
                  page: ScheduleShopRoute.page,
                  path: 'schedule',
                  meta: const {
                    'title': 'Jam Operasional',
                    'never_scroll_pyhsic': true,
                    'leading': true,
                    'title_center': true
                  }
                ),
                AutoRoute(  
                  page: MgtHolidayRoute.page,
                  path: 'mgt_holiday',
                  meta: const {
                    'title': 'Tambah Jadwal Libur',
                    'never_scroll_pyhsic': true,
                    'leading': true,
                    'title_center': true
                  }
                ),
                AutoRoute(  
                  page: MgtHolidayTimeRoute.page,
                  path: 'mgt_holiday_time',
                  meta: const {
                    'title': 'Ubah Jam Operasional',
                    'never_scroll_pyhsic': true,
                    'leading': true,
                    'title_center': true
                  }
                ),
              ]
            ),
          ]
        )
      ]
    )
  ];
}