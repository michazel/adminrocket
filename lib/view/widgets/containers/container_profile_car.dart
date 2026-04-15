import 'package:adminrocket/core/custom/custom_svg.dart';
import 'package:adminrocket/model/car/car.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:adminrocket/core/custom/custom_colors.dart';
import 'package:adminrocket/core/ext.dart';

class ContainerProfileCar extends StatelessWidget {
  final Car car;

  const ContainerProfileCar({
    super.key,
    required this.car,
  });

  @override
  Widget build(BuildContext context) {
    final containerWidth = MediaQuery.of(context).size.width * 2 / 3;

    return SizedBox(
      width: containerWidth,
      height: 130,
      child: LayoutBuilder(
        builder: (_, constraints) {
          return Stack(
            clipBehavior: Clip.none,
            children: [
              Container(
                margin: const EdgeInsets.only(left: 8),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [
                      CustomColors.primaryColor,
                      Color.fromRGBO(200, 24, 29, 1),
                      Color.fromRGBO(135, 16, 20, 1),
                    ],
                    stops: [0.0, 0.65, 1.0],
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                  ),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Padding(
                  padding: const EdgeInsets.only(left: 18),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text(
                        'Nama & Ukuran',
                        style: TextStyle(color: Colors.white),
                      ),
                      Text(
                        '${car.brand ?? ''} | ${car.size ?? ''}',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      0.height20,
                      Row(
                        children: [
                          _info('Plat Nomor', car.plate ?? ''),
                          0.width8,
                          Container(width: 2, height: 36, color: Colors.white),
                          0.width8,
                          _info('Warna', car.color ?? ''),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              Positioned(
                right: -constraints.maxWidth * 0.06,
                top: -25,
                child: SvgPicture.asset(
                  CustomSvg.whiteRocket,
                  height: 130,
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _info(String title, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: const TextStyle(color: Colors.white)),
        Text(
          value,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      ],
    );
  }
}
