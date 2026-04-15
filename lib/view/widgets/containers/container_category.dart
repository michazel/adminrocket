import 'package:adminrocket/model/category_service/category_service.dart';
import 'package:flutter/material.dart';

class ContainerCategory extends StatelessWidget {
  final CategoryService category;
  
  const ContainerCategory({
    super.key,
    required this.category,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width - 24,
      decoration: BoxDecoration(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(8)
      ),
      child: Row(  
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 4),
            child: Text(  
              category.category ?? '',
              style: const TextStyle(  
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: Colors.black
              ),
            ),
          ),
        ]
      ),
    );
  }
}