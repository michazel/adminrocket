import 'package:flutter/widgets.dart';

extension Ext on num {
  SizedBox get height2 => const SizedBox(height: 2);
  SizedBox get height4 => const SizedBox(height: 4);
  SizedBox get height8 => const SizedBox(height: 8);
  SizedBox get height12 => const SizedBox(height: 12);
  SizedBox get height16 => const SizedBox(height: 16);
  SizedBox get height20 => const SizedBox(height: 20);
  SizedBox get height24 => const SizedBox(height: 24);
  SizedBox get height32 => const SizedBox(height: 32);

  SizedBox get width2 => const SizedBox(width: 2);
  SizedBox get width4 => const SizedBox(width: 4);
  SizedBox get width8 => const SizedBox(width: 8);
  SizedBox get width12 => const SizedBox(width: 12);
  SizedBox get width16 => const SizedBox(width: 16);
  SizedBox get width20 => const SizedBox(width: 20);
  SizedBox get width24 => const SizedBox(width: 24);
}

extension DateOnlyCompare on DateTime {
  bool isSameDate(DateTime other) {
    return year == other.year &&
           month == other.month &&
           day == other.day;
  }
}
