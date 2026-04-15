import 'package:adminrocket/core/custom/custom_colors.dart';
import 'package:adminrocket/core/ext.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class CalendarHeader extends StatelessWidget {
  final void Function() onTapBack;
  final void Function() onTapNext;
  final void Function(DateTime) onTapDate;
  final DateTime selectedDate;
  final List<DateTime> dates;

  const CalendarHeader({
    super.key,
    required this.onTapBack,
    required this.onTapNext,
    required this.onTapDate,
    required this.selectedDate,
    required this.dates
  });

  @override
  Widget build(BuildContext context) {
    return Column(  
      children: [
        Row(
          children: [
            Text(
              DateFormat('EEEE, d MMMM y', 'id_ID').format(selectedDate),
              style: const TextStyle(
                fontSize: 14, 
                fontWeight: FontWeight.bold,
                color: CustomColors.primaryColor,
              ),
            ),
            const Spacer(flex: 1),
            GestureDetector(
              onTap: onTapBack,
              child: Container(  
                height: 25,
                width: 25,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: const Color.fromRGBO(218, 218, 218, 1),
                    width: 0.5
                  )
                ),
                child: const Center(  
                  child: Icon(
                    Icons.arrow_back_ios_new_rounded,
                    color: CustomColors.grey,
                    size: 12,
                  ),
                ),
              )
            ),
            0.width24,
            GestureDetector(
              onTap: onTapNext,
              child: Container(  
                height: 25,
                width: 25,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: const Color.fromRGBO(218, 218, 218, 1),
                    width: 0.5
                  )
                ),
                child: const Center(  
                  child: Icon(
                    Icons.arrow_forward_ios_rounded,
                    color: CustomColors.grey,
                    size: 12,
                  ),
                ),
              )
            )
          ],
        ),
        0.height12,
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: dates.map((date) {
            final isSelected = DateUtils.isSameDay(date, selectedDate);
        
            return GestureDetector(
              onTap: () => onTapDate(date),
              child: Container(
                height: 40,
                width: (MediaQuery.of(context).size.width - 12 - 24) / dates.length,
                decoration: BoxDecoration(
                  color: isSelected
                    ? CustomColors.primaryColor
                    : const Color.fromRGBO(240, 240, 240, 1),
                  borderRadius: BorderRadius.circular(20)
                ),
                child: Center(
                  child: Text(
                    DateFormat.EEEE('id_ID').format(date),
                    style: TextStyle(
                      fontSize: 14, 
                      fontWeight: FontWeight.bold,
                      color: isSelected ? Colors.white : Colors.black,
                    ),
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }
}