import 'package:adminrocket/core/app_route/app_route.gr.dart';
import 'package:adminrocket/core/util.dart';
import 'package:auto_route/auto_route.dart';

class RoleGuard extends AutoRouteGuard {
  @override
  void onNavigation(NavigationResolver resolver, StackRouter router) async {
    try {
      final roles = await getUserRoles();
      
      if (roles.contains('owner') || roles.contains('admin')) {
        // Jika role cocok, lanjutkan
        resolver.next(true);
      } else {
        // Role tidak cocok -> redirect ke halaman lain
        router.replace(const FinishedAccountRoute());
      }
    } catch (e) {
      // Jika token invalid, arahkan ke login
      router.replace(const AuthWrapperRoute());
    }
  }
}
