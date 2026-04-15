import 'package:adminrocket/core/app_route/app_route.gr.dart';
import 'package:adminrocket/core/custom/custom_colors.dart';
import 'package:adminrocket/core/custom/custom_icons.dart';
import 'package:auto_route/auto_route.dart';
import 'package:google_nav_bar/google_nav_bar.dart';
import 'package:flutter/material.dart';

@RoutePage()
class DashboardPage extends StatelessWidget {
  final ValueNotifier<bool> isLockSwipe = ValueNotifier(false);

  DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      child: ValueListenableBuilder(
        valueListenable: isLockSwipe,
        builder: (_, value, child) => AutoTabsRouter.pageView(
          physics: (context.topRoute.meta['never_scroll_pyhsic'] != null) 
          ? const NeverScrollableScrollPhysics() : value
            ? const NeverScrollableScrollPhysics()
            : const PageScrollPhysics(),
          routes: [
            HomeWrapperRoute(children: [
              HomeRoute(isLockSwipe: isLockSwipe),
            ]),
            const SettingWrapperRoute()
          ],
          builder: (context, child, _) {
            final tabsRouter = AutoTabsRouter.of(context);
        
            return Scaffold(  
              appBar: (context.topRoute.meta['title'] != null) ? AppBar(
                title: (context.topRoute.meta['title_center'] != null) ? null 
                : Text(
                  context.topRoute.meta['title'],
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 20
                  )
                ),
                flexibleSpace: (context.topRoute.meta['title_center'] != null) ? Stack(
                  children: [
                    Center(
                      child: SafeArea(
                        child: Text(
                          context.topRoute.meta['title'],
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 20
                          ),
                        ),
                      ),
                    ),
                  ],
                ) : null,
                automaticallyImplyLeading: false,
                leading: (context.topRoute.meta['leading'] != null)
                ? IconButton(  
                  splashColor: Colors.transparent,
                  highlightColor: Colors.transparent,
                  onPressed: () {
                    final tabsRouter = AutoTabsRouter.of(context);
                    final activeStack = tabsRouter.stackRouterOfIndex(tabsRouter.activeIndex);

                    if (activeStack!.canPop()) {
                      activeStack.maybePop();
                      return;
                    }

                    context.router.maybePop();
                  },
                  icon: const Icon(
                    Icons.arrow_back_ios_rounded,
                    size: 18,
                  )
                ) : null,
                backgroundColor: Colors.white,
              ) : null,
              backgroundColor: Colors.white,
              body: child,
              bottomNavigationBar: (context.topRoute.meta['footer'] != null) ? Material(
                color: Colors.white,
                elevation: 1,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 52, vertical: 12),
                  child: GNav(
                    gap: 8,
                    activeColor: Colors.white,
                    tabBackgroundColor: CustomColors.primaryColor,
                    textStyle: const TextStyle(  
                      color: Colors.white
                    ),
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
                    onTabChange: tabsRouter.setActiveIndex,
                    selectedIndex: tabsRouter.activeIndex,
                    tabs: [
                      GButton(  
                        icon: tabsRouter.activeIndex == 0
                          ? CustomIcons.homeActive
                          : CustomIcons.homeInactive,
                        text: 'Beranda'
                      ),
                      GButton(  
                        icon: tabsRouter.activeIndex == 1
                          ? CustomIcons.settingActive
                          : CustomIcons.settingInactive,
                        text: 'Setting'
                      ),
                    ]
                  ),
                ),
              ) : null
            );
          }
        ),
      ),
    );
  }
}