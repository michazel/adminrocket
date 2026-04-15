import 'package:adminrocket/core/app_route/app_route.gr.dart';
import 'package:adminrocket/core/auth/auth_service.dart';
import 'package:adminrocket/core/custom/custom_colors.dart';
import 'package:adminrocket/core/custom/custom_svg.dart';
import 'package:adminrocket/core/ext.dart';
import 'package:adminrocket/core/util.dart';
import 'package:adminrocket/view/blocs/setting/setting_bloc.dart';
import 'package:adminrocket/view/widgets/content/content_pro_btn.dart';
import 'package:adminrocket/view/widgets/buttons/btn.dart';
import 'package:adminrocket/view/widgets/buttons/setting_button.dart';
import 'package:adminrocket/view/widgets/overlays/show_alert.dart';
import 'package:adminrocket/view/widgets/overlays/show_confirmation.dart';
import 'package:auto_route/auto_route.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

@RoutePage()
class SettingPage extends StatelessWidget {
  const SettingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        systemNavigationBarColor: Colors.white,
        statusBarIconBrightness: Brightness.dark,
      ),
      child: BlocListener<SettingBloc, SettingState>(
        listener: (_, state) {
          if (state.status == StatusNow.failure) {
            showAlert(
              context, 
              title: 'Error', 
              content: state.message
            );
            context.read<SettingBloc>().add(const SettingEvent.onResetStatus());
          }
        },
        child: SafeArea(  
          child: ScrollConfiguration(
            behavior: const ScrollBehavior().copyWith(overscroll: false),
            child: SingleChildScrollView(
              child: BlocBuilder<SettingBloc, SettingState>(
                builder: (_, state) {
                  final user = state.user;
                  final shop = state.shop;
            
                  return Column(  
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(  
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        child: Container(  
                          width: MediaQuery.of(context).size.width - 24,
                          height: 100,
                          decoration: BoxDecoration(  
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(  
                              color: CustomColors.grey,
                              width: 0.5
                            )
                          ),
                          child: Row(  
                            crossAxisAlignment: CrossAxisAlignment.center,
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              0.width16,
                              Container(  
                                height: 60,
                                width: 60,
                                decoration: const BoxDecoration(
                                  shape: BoxShape.circle
                                ),
                                child: user?.pictureUrl == null ? const SizedBox.shrink() : ClipRRect(
                                  borderRadius: BorderRadius.circular(20),
                                  child: CachedNetworkImage(
                                    imageUrl: user?.pictureUrl ?? '',
                                    fit: BoxFit.cover
                                  ),
                                ),
                              ),
                              0.width16,
                              Expanded(
                                child: Column(  
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(  
                                      user?.name ?? '',
                                      style: const TextStyle(  
                                        fontWeight: FontWeight.bold,
                                        fontSize: 15
                                      ),
                                      overflow: TextOverflow.ellipsis,
                                      maxLines: 1,
                                    ),
                                    Text(  
                                      (user != null && user.phone != null) ? formatPhoneNumber(user.phone!) : '',
                                      style: const TextStyle(  
                                        color: Color.fromRGBO(180, 180, 180, 1),
                                        fontSize: 11,
                                        fontWeight: FontWeight.bold
                                      ),
                                      overflow: TextOverflow.ellipsis,
                                      maxLines: 1,
                                    )
                                  ]
                                ),
                              ),
                              0.width20,
                              Container(  
                                height: 40,
                                padding: const EdgeInsets.symmetric(horizontal: 12),
                                decoration: BoxDecoration(  
                                  color: CustomColors.primaryColor,
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Center(
                                  child: Text(  
                                    user?.role ?? '',
                                    style: const TextStyle(  
                                      color: Colors.white
                                    )
                                  ),
                                )
                              ),
                              16.width16
                            ]
                          )
                        )
                      ),
                      0.height24,
                      Padding(  
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        child: Column(  
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(  
                              'Akun & Privasi',
                              style: TextStyle(  
                                fontWeight: FontWeight.bold,
                                fontSize: 14
                              )
                            ),
                            0.height12,
                            SettingButton(  
                              text: 'Setting Akun',
                              borderColor: CustomColors.grey,
                              icon: CustomSvg.profile,
                              onPressed: () {
                                context.pushRoute(const ProfileRoute());
                              },
                            ),
                            0.height16,
                            const Text(  
                              'Operasional',
                              style: TextStyle(  
                                fontWeight: FontWeight.bold,
                                fontSize: 14
                              )
                            ),
                            0.height12,
                            Container(  
                              width: MediaQuery.of(context).size.width,
                              height: 102,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(20),
                                border: Border.all(
                                  width: 0.5,
                                  color: CustomColors.grey,
                                )
                              ),
                              child: Column(  
                                children: [
                                  GestureDetector(
                                    child: Container(
                                      height: 50,
                                      color: Colors.transparent,
                                      child: const ContentProBtn(
                                        icon: CustomSvg.shop, 
                                        text: 'Profile dan Alamat Bisnis'
                                      ),
                                    ),
                                    onTap: () {
                                      context.pushRoute(ShopRoute(shop: shop));
                                    },
                                  ),
                                  Container(
                                    height: 0.2,
                                    color: CustomColors.grey,
                                    margin: const EdgeInsets.symmetric(horizontal: 16),
                                  ),
                                  GestureDetector(
                                    onTap: () {
                                      context.pushRoute(const ScheduleShopRoute()).whenComplete(() {
                                        if(context.mounted) {
                                          context.read<SettingBloc>().add(SettingEvent.onSaveSchedules(
                                            schedules: context.read<SettingBloc>().state.originalSchedules
                                          ));
            
                                          context.read<SettingBloc>().add(const SettingEvent.onResetHolidayIds());
                                        }
                                      });
                                    },
                                    child: Container(
                                      height: 50,
                                      color: Colors.transparent,
                                      child: const ContentProBtn(
                                        icon: CustomSvg.clock, 
                                        text: 'Jam Operasional'
                                      ),
                                    ),
                                  ),
                                ]
                              )
                            ),
                            0.height32,
                            Align(
                              alignment: Alignment.center,
                              child: Btn(  
                                width: MediaQuery.of(context).size.width,
                                height: 50,
                                colorBtn: Colors.white,
                                text: 'Log Out',
                                textColor: CustomColors.primaryColor,
                                fontSize: 14,
                                onTap: () async {
                                  showConfirmation(
                                    context, 
                                    title: 'Anda yakin ingin Keluar ?', 
                                    content: 'Anda masih bisa login lagi dengan akun yang sama ketika anda ingin memesan layanan kami', 
                                    onYes: () async {
                                      await FirebaseAuth.instance.signOut();
                                      if(context.mounted) {
                                        context.router.pushAndPopUntil(
                                          const AuthWrapperRoute(),
                                          predicate: (_) => false,
                                        );
                                      }
                                      await logout(); 
                                      
                                      if(context.mounted) {
                                        context.read<SettingBloc>().add(const SettingEvent.onReset());
                                      }
                                    }
                                  );
                                },
                                borderBtn: Border.all(
                                  color: CustomColors.primaryColor,
                                  width: 1
                                ),
                                borderRadius: BorderRadius.circular(30),
                              ),
                            )
                          ],
                        )
                      )
                    ]
                  );
                } 
              ),
            ),
          )
        ),
      ),
    );
  }
}