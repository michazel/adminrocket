import 'package:flutter/material.dart';
import 'package:adminrocket/core/custom/custom_colors.dart';
import 'package:adminrocket/core/ext.dart';
import 'package:adminrocket/view/widgets/buttons/btn.dart';

void showAlert(
  BuildContext context, 
  {
    required String title,
    required String content,
  }) async {
  await showGeneralDialog(
    context: context,
    barrierDismissible: true,
    barrierLabel: 'Dismiss',
    barrierColor: Colors.black.withValues(alpha: 0.15), 
    transitionDuration: const Duration(milliseconds: 200),
    pageBuilder: (_, __, ___) => Center(
      child: Container(
        width: MediaQuery.of(context).size.width - 48,
        decoration: BoxDecoration(  
          color: Colors.white,
          borderRadius: BorderRadius.circular(12)
        ),
        child: Padding(  
          padding: const EdgeInsets.all(24),
          child: Column(  
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(  
                title,
                style: const TextStyle(  
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                  color: Colors.black,
                  decoration: TextDecoration.none,
                  fontFamily: 'Inter'
                )
              ),
              0.height12,
              Text(  
                content,
                style: const TextStyle(  
                  fontSize: 12,
                  fontWeight: FontWeight.normal,
                  color: Colors.black,
                  decoration: TextDecoration.none,
                  fontFamily: 'Inter'
                )
              ),
              0.height32,
              Btn(  
                width: MediaQuery.of(context).size.width - 48 - 12,
                colorBtn: CustomColors.primaryColor,
                text: 'Oke',
                textColor: Colors.white,
                fontSize: 12,
                borderRadius: BorderRadius.circular(12),
                onTap: () => Navigator.of(context, rootNavigator: true).pop()
              ),
            ],
          )
        )
      ),
    ),
  );
}