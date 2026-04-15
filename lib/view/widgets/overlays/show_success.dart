import 'package:adminrocket/core/custom/custom_svg.dart';
import 'package:adminrocket/core/ext.dart';
import 'package:adminrocket/main.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

void showSuccess(BuildContext context, {
  required String content
}) {
  final overlay = MyApp.navigatorKey.currentState!.overlay!;

  late OverlayEntry success;
  late AnimationController controller;
  late Animation<Offset> animation;

  controller = AnimationController(
    vsync: overlay,
    duration: const Duration(milliseconds: 400),
  );

  animation = Tween<Offset>(
    begin: const Offset(0, -1),
    end: Offset.zero,
  ).animate(CurvedAnimation(parent: controller, curve: Curves.easeOut));

  success = OverlayEntry(
    builder: (context) => Positioned(
      left: 0,
      right: 0,
      child: Material(
        color: Colors.transparent,
        child: Align(
          alignment: Alignment.topCenter,
          child: SlideTransition(
            position: animation,
            child: Container(
              height: 40,
              margin: const EdgeInsets.only(top: 150),
              padding: const EdgeInsets.symmetric(horizontal: 8),
              decoration: BoxDecoration(
                color: const Color.fromRGBO(247, 247, 247, 1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SvgPicture.asset(
                    CustomSvg.roundedCheckWhite,
                    height: 20,
                    width: 20,
                  ),
                  0.width4,
                  Text(
                    content,
                    style: const TextStyle(
                      color: Colors.black, 
                      fontSize: 14
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    ),
  );

  overlay.insert(success);
  controller.forward();

  Future.delayed(const Duration(seconds: 2), () async {
    await controller.reverse();
    success.remove();
    controller.dispose();
  });
}
