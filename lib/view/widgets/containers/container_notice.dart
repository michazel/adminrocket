import 'package:adminrocket/core/ext.dart';
import 'package:flutter/material.dart';

class ContainerNotice extends StatelessWidget {
  final String notice;

  const ContainerNotice({
    super.key,
    required this.notice
  });

  @override
  Widget build(BuildContext context) {
    return Container(  
      width: MediaQuery.of(context).size.width - 24,
      height: 36,
      decoration: BoxDecoration( 
        color: const Color.fromRGBO(244, 244, 244, 1),
        borderRadius: BorderRadius.circular(12)
      ),
      padding: const EdgeInsets.only(left: 12),
      child: Row(  
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          const Icon(
            Icons.info,
            size: 20,
            color: Color.fromRGBO(105, 108, 123, 1)
          ),
          0.width8,
          Expanded(
            child: Text(  
              notice,
              style: const TextStyle(  
                fontSize: 10
              ),
              softWrap: true,
              overflow: TextOverflow.visible,
            ),
          )
        ],
      )
    );
  }
}