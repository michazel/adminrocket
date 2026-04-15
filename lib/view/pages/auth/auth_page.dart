import 'package:adminrocket/core/app_route/app_route.gr.dart';
import 'package:adminrocket/core/auth/auth_service.dart';
import 'package:adminrocket/core/custom/custom_colors.dart';
import 'package:adminrocket/core/custom/custom_images.dart';
import 'package:adminrocket/core/custom/custom_svg.dart';
import 'package:adminrocket/core/ext.dart';
import 'package:adminrocket/core/injection/injection.dart';
import 'package:adminrocket/core/notification/firebase_messaging_service.dart';
import 'package:adminrocket/core/role_manager.dart';
import 'package:adminrocket/core/util.dart';
import 'package:adminrocket/view/blocs/setting/setting_bloc.dart';
import 'package:adminrocket/view/widgets/buttons/btn.dart';
import 'package:adminrocket/view/widgets/overlays/show_alert.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:jwt_decoder/jwt_decoder.dart';

final storage = getIt<FlutterSecureStorage>();

@RoutePage()
class AuthPage extends StatefulWidget {
  const AuthPage({super.key});

  @override
  State<AuthPage> createState() => _AuthPageState();
}

class _AuthPageState extends State<AuthPage> {
  final ValueNotifier<bool> isLoading = ValueNotifier(false);

  @override
  void initState() {
    isLoading.value = false;
    _checkLogin();
    super.initState();
  }

  Future<void> _checkLogin() async {
    final accessToken = await isLoggedIn();

    if (accessToken != null) {
      Map<String, dynamic> decoded = JwtDecoder.decode(accessToken);
      await RoleManager().initRole();

      if(mounted) {
        context.read<SettingBloc>().add(SettingEvent.onLoadSetting(keycloakId: decoded['sub']));
        context.pushRoute(const DashboardWrapperRoute());
      }
      await FirebaseMessagingService.registerFcmTokenForUser(decoded['sub'] ?? '');
    }
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
      ),
      child: Scaffold(  
        body: Container(  
          width: double.infinity,
          height: double.infinity,
          decoration: const BoxDecoration(  
            image: DecorationImage(  
              image: AssetImage(CustomImages.auth),
              fit: BoxFit.cover
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.only(left: 12, right: 12, bottom: 20),
            child: Column(  
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                const Text(  
                  'Cepat, Mudah, Terkendali',
                  style: TextStyle(  
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                    color: Colors.white
                  )
                ),
                0.height8,
                const Text(  
                  'Nikmati kemudahan manajemen dan pemantauan bisnis Anda, kapan saja, di mana saja',
                  style: TextStyle(  
                    fontWeight: FontWeight.w500,
                    fontSize: 14,
                    color: Colors.white
                  ),
                ),
                0.height32,
                ValueListenableBuilder(
                  valueListenable: isLoading,
                  builder: (_, val, child) => Btn(  
                    width: MediaQuery.of(context).size.width - 24,
                    onTap: !val ? () async {
                      isLoading.value = true;

                      final data = await auth();
                      await RoleManager().initRole();
                  
                      if (!context.mounted) return;
                  
                      if (data == null) {
                        isLoading.value = false;
                        showAlert(
                          context,
                          title: 'Perhatian',
                          content: 'Gagal autentikasi',
                        );
                        return;
                      }
                      final isNewUser = data['newUser'] == true || data['newUser'] == null;
                      
                      if(context.mounted) {
                        if (isNewUser) {
                          isLoading.value = false;
                          context.pushRoute(AddProfileRoute(data: data));
                        } else {
                          isLoading.value = false;
                          context.read<SettingBloc>().add(SettingEvent.onLoadSetting(keycloakId: data['sub']));
                          context.pushRoute(const DashboardWrapperRoute());
                          await FirebaseMessagingService.registerFcmTokenForUser(data['sub']);
                        }
                      }
                    } : null,
                    colorBtn: Colors.white,
                    textColor: Colors.black,
                    text: 'Masuk Dengan Google',
                    icon: !val ? CustomSvg.googleColor : null,
                    fontSize: 16,
                    iconSize: 20,
                    borderRadius: BorderRadius.circular(8),
                    child: val ? const SizedBox(
                      height: 20,
                      width: 20,
                      child: CircularProgressIndicator(
                        color: CustomColors.primaryColor
                      ),
                    ) : null
                  ),
                ),
              ]
            ),
          ),
        )
      ),
    );
  }
}