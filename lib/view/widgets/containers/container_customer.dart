import 'package:adminrocket/core/custom/custom_colors.dart';
import 'package:adminrocket/core/ext.dart';
import 'package:adminrocket/model/car/car.dart';
import 'package:adminrocket/model/user/user.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

class ContainerCustomer extends StatelessWidget {
  final User user;
  final Car car;
  final void Function() onTapHistory;
  final void Function() onTapProfile;

  const ContainerCustomer({
    super.key, 
    required this.user,
    required this.car,
    required this.onTapHistory,
    required this.onTapProfile,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Container(  
        width: MediaQuery.of(context).size.width - 24,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
        decoration: BoxDecoration(
          color: CustomColors.semiWhite,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(  
          children: [
            GestureDetector(
              onTap: onTapProfile,
              child: Material(
                color: Colors.transparent,
                child: Row( 
                  children: [
                    Container(  
                      height: 40,
                      width: 40,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: user.pictureUrl == null 
                          ? CustomColors.grey : Colors.transparent,
                      ),
                      child: user.pictureUrl == null ? const Icon(
                        Icons.person,
                        size: 30,
                        color: Colors.white,
                      ) : ClipOval(
                        child: CachedNetworkImage(
                          imageUrl: user.pictureUrl ?? '',
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    0.width16,
                    Expanded(
                      child: Column(  
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(  
                            user.name ?? '-',
                            style: const TextStyle(  
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                              color: Colors.black
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          0.height4,
                          Text.rich(
                            TextSpan(  
                              children: [
                                TextSpan(
                                  text: "${car.brand ?? '-'} | ",
                                  style: const TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.black
                                  )
                                ),
                                TextSpan(
                                  text: car.plate ?? '-',
                                  style: const TextStyle(  
                                    fontSize: 12,
                                    fontWeight: FontWeight.normal,
                                    color: Colors.black
                                  )
                                )
                              ]
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                    0.width16,
                    Column(  
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(  
                          user.point?.toString() ?? '0',
                          style: const TextStyle(  
                            color: Color.fromRGBO(251, 188, 5, 1),
                            fontWeight: FontWeight.bold,
                            fontSize: 12
                          )
                        ),
                        4.height4,
                        const Text(  
                          'Poin',
                          style: TextStyle(  
                            fontSize: 12,
                            fontWeight: FontWeight.normal,
                            color: Colors.black
                          )
                        )
                      ],
                    )
                  ],
                ),
              ),
            ),
            0.height16,
            Container(  
              width: MediaQuery.of(context).size.width - 48,
              height: 1,
              color: CustomColors.grey
            ),
            GestureDetector(
              onTap: onTapHistory,
              child: const Material(
                color: Colors.transparent,
                child: Row(  
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(  
                      'Riwayat Transaksi',
                      style: TextStyle(  
                        color: CustomColors.darkGrey,
                        fontSize: 12,
                        fontWeight: FontWeight.normal
                      )
                    ),
                    SizedBox(
                      height: 32,
                      child: Align(
                        alignment: Alignment.center,
                        child: Text(  
                          'Lihat Semua',
                          style: TextStyle(  
                            color: CustomColors.primaryColor,
                            fontSize: 12,
                            fontWeight: FontWeight.normal
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            )
          ],
        )
      ),
    );
  }
}