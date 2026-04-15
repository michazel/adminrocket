import 'package:adminrocket/core/custom/custom_colors.dart';
import 'package:adminrocket/core/ext.dart';
import 'package:adminrocket/view/widgets/containers/container_time.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class ContentEditSchedule extends StatelessWidget {
  final String day;
  final String start;
  final String end;
  final bool readOnly;
  final void Function(String start, String end) onTap;

  const ContentEditSchedule({
    super.key,
    required this.day,
    required this.start,
    required this.end,
    required this.readOnly,
    required this.onTap
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(  
        children: [
          SizedBox(
            width: 60,
            child: Text(  
              day,
              style: const TextStyle(  
                fontSize: 14,
                fontWeight: FontWeight.bold
              ),
            ),
          ),
          const Spacer(flex: 1),
          ContainerTime(
            onTap: readOnly ? null :
            (time) => onTap(DateFormat('HH:mm').format(time!), end),
            time: start
          ),
          0.width4,
          Container(  
            height: 2,
            width: 12,
            decoration: BoxDecoration(
              color: CustomColors.darkGrey,
              borderRadius: BorderRadius.circular(4)
            ),
          ),
          0.width4,
          ContainerTime(
            onTap: readOnly ? null : 
            (time) => onTap(start, DateFormat('HH:mm').format(time!)),
            time: end
          )
        ],
      ),
    );
  }
}