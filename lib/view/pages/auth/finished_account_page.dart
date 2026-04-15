import 'package:adminrocket/core/app_route/app_route.gr.dart';
import 'package:adminrocket/core/auth/auth_service.dart';
import 'package:adminrocket/core/custom/custom_colors.dart';
import 'package:adminrocket/core/custom/custom_images.dart';
import 'package:adminrocket/core/ext.dart';
import 'package:adminrocket/view/widgets/buttons/btn.dart';
import 'package:adminrocket/view/widgets/clipper/curve_cut.dart';
import 'package:auto_route/auto_route.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

@RoutePage()
class FinishedAccountPage extends StatelessWidget {
  const FinishedAccountPage({super.key});

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
      ),
      child: Scaffold(  
        backgroundColor: Colors.white,
        body: Stack(
          children: [
            Column(
              children: [
                ClipPath(
                  clipper: const CurveCut(),
                  child: Container(  
                    width: double.infinity,
                    height: MediaQuery.of(context).size.height / 2,
                    decoration: const BoxDecoration(  
                      image: DecorationImage(  
                        image: AssetImage(CustomImages.finish),
                        fit: BoxFit.cover
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 24, right: 24),
                  child: Column(  
                    children: [
                      const Text(
                        'Anda telah berhasil membuat akun Rocket Car Wash & Detailing',
                        style: TextStyle(  
                          fontSize: 26,
                          fontWeight: FontWeight.bold
                        ),
                        textAlign: TextAlign.center,
                      ),
                      0.height8,
                      const Text(  
                        'Silahkan untuk mengkonfirmasi ke owner untuk bisa mengakses dashboard',
                        style: TextStyle(  
                          fontSize: 14,
                          fontWeight: FontWeight.normal
                        ),
                        textAlign: TextAlign.center,
                      )
                    ]
                  ),
                )
              ],
            ),
            Align(
              alignment: Alignment.bottomCenter,
              child: Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Btn(  
                  width: MediaQuery.of(context).size.width - 24,
                  onTap: () async{
                    await FirebaseAuth.instance.signOut();
                    await logout();
                    if(context.mounted) context.router.replace(const AuthRoute());
                  },
                  colorBtn: CustomColors.primaryColor,
                  text: 'selesai',
                  textColor: Colors.white,
                  fontSize: 12,
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
          ],
        )
      ),
    );
  }
}