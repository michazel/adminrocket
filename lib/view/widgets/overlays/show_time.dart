import 'package:flutter/cupertino.dart';
import 'package:adminrocket/core/custom/custom_colors.dart';
import 'package:adminrocket/core/ext.dart';
import 'package:adminrocket/view/widgets/buttons/btn.dart';
import 'package:flutter/material.dart';

void showTime(BuildContext context, {
  required final void Function(DateTime?) onTap,
  final int? minimumHour,
  final bool isAllTime = false,
  final int interval = 30
}) async {
  DateTime? newTime;

  await showGeneralDialog(
    context: context,
    barrierDismissible: true,
    barrierLabel: 'Dismiss',
    barrierColor: Colors.black.withValues(alpha: 0.15), 
    transitionDuration: const Duration(milliseconds: 200),
    pageBuilder: (_, __, ___) => Align(
      alignment: Alignment.bottomCenter,
      child: Container(
        width: MediaQuery.of(context).size.width,
        height: 280,
        padding: const EdgeInsets.all(12),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(20),
            topRight: Radius.circular(20)
          )
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(  
              height: 5,
              width: 60,
              decoration: BoxDecoration(  
                borderRadius: BorderRadius.circular(10),
                color: CustomColors.lightGrey
              ),
            ),
            20.height20,
            ClipRRect(
              borderRadius: BorderRadiusGeometry.circular(12),
              child: SizedBox(
                height: 150,
                child: CupertinoDatePicker(
                  backgroundColor: Colors.white,
                  mode: CupertinoDatePickerMode.time,
                  use24hFormat: true,
                  initialDateTime: DateTime(1, 1, 1, minimumHour ?? 8, 0),
                  minimumDate: DateTime(1, 1, 1, isAllTime ? 0 : (minimumHour ?? 8), 0),
                  maximumDate: DateTime(1, 1, 1, isAllTime ? 23 : 20, 30),
                  minuteInterval: interval,
                  onDateTimeChanged: (DateTime time) {
                    newTime = time;
                  },
                ),
              ),
            ),
            20.height20,
            Btn(  
              width: MediaQuery.of(context).size.width - 48 - 12,
              onTap: () {
                onTap(newTime ?? ((minimumHour != null && minimumHour > 20)
                  ? null : DateTime(1, 1, 1, minimumHour ?? 8, 0)));
                
                Navigator.of(context, rootNavigator: true).pop();
              },
              colorBtn: CustomColors.primaryColor,
              textColor: Colors.white,
              text: 'Atur Jam',
              fontSize: 12,
              borderRadius: BorderRadius.circular(8),
            ),
          ],
        ),
      ),
    ),
  );
}