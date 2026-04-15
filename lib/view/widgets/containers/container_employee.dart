import 'package:adminrocket/core/custom/custom_colors.dart';
import 'package:adminrocket/core/custom/custom_svg.dart';
import 'package:adminrocket/core/ext.dart';
import 'package:adminrocket/model/user/user.dart';
import 'package:adminrocket/view/widgets/buttons/btn.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

class ContainerEmployee extends StatelessWidget {
  final User user;
  final void Function() onTapEdit;
  final void Function() onTapDelete;

  const ContainerEmployee({
    super.key,
    required this.user,
    required this.onTapEdit,
    required this.onTapDelete
  });

  @override
  Widget build(BuildContext context) {
    return Container(  
      width: MediaQuery.of(context).size.width - 24,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 24),
      margin: const EdgeInsets.only(top: 12),
      decoration: BoxDecoration(  
        color: CustomColors.semiWhite,
        borderRadius: BorderRadius.circular(12)
      ),
      child: Row(  
        children: [
          Container(  
            height: 35,
            width: 35,
            decoration: const BoxDecoration(
              shape: BoxShape.circle
            ),
            child: user.pictureUrl == null ? const SizedBox.shrink() : ClipOval(
              child: CachedNetworkImage(
                imageUrl: user.pictureUrl ?? '',
                fit: BoxFit.cover,
              ),
            ),
          ),
          0.width12,
          Expanded(
            child: Column(  
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(  
                  user.name ?? '',
                  style: const TextStyle(  
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: Colors.black
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                0.height4,
                Text(  
                  user.role ?? '',
                  style: const TextStyle(  
                    fontSize: 14,
                    fontWeight: FontWeight.normal,
                    color: Colors.black
                  ),
                ),
              ],
            ),
          ),
          0.width16,
          Row(  
            children: [
              Btn(  
                colorBtn: Colors.white,
                borderBtn: Border.all(
                  color: CustomColors.primaryColor,
                  width: 1
                ),
                icon: CustomSvg.pencil,
                iconSize: 14,
                borderRadius: BorderRadius.circular(12),
                text: '',
                onTap: onTapEdit,
                height: 40,
                width: 40,
              ),
              0.width8,
              Btn(  
                colorBtn: Colors.white,
                borderBtn: Border.all(
                  color: CustomColors.primaryColor,
                  width: 1
                ),
                icon: CustomSvg.trash,
                iconSize: 14,
                borderRadius: BorderRadius.circular(12),
                text: '',
                onTap: onTapDelete,
                height: 40,
                width: 40,
              ),
            ],
          )
        ],
      )
    );
  }
}