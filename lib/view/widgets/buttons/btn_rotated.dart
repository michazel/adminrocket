import 'package:adminrocket/core/app_route/app_route.gr.dart';
import 'package:adminrocket/core/custom/custom_colors.dart';
import 'package:adminrocket/core/custom/custom_svg.dart';
import 'package:adminrocket/core/ext.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class BtnRotated extends StatefulWidget {
  const BtnRotated({super.key});

  @override
  State<BtnRotated> createState() => _BtnRotatedState();
}

class _BtnRotatedState extends State<BtnRotated> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _rotation;
  bool isCross = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    );

    _rotation = Tween<double>(begin: 0, end: 0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOut),
    );
  }

  void _toggle() {
    setState(() {
      isCross = !isCross;
      if (isCross) {
        // rotasi 360° + 45° = 405° → 1.125 turns
        _rotation = Tween<double>(begin: _rotation.value, end: 1.125).animate(
          CurvedAnimation(parent: _controller, curve: Curves.easeOut),
        );
      } else {
        // kembali ke posisi semula (0)
        _rotation = Tween<double>(begin: _rotation.value, end: 0).animate(
          CurvedAnimation(parent: _controller, curve: Curves.easeOut),
        );
      }
      _controller
        ..reset()
        ..forward();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      height: isCross ? 45 + 45 + 55 : 55,
      width: isCross ? 120 : 55,
      color: Colors.transparent,
      child: OverflowBox(
        maxWidth: double.infinity,
        maxHeight: double.infinity,
        alignment: Alignment.bottomRight,
        child: Stack(
          alignment: Alignment.bottomRight,
          clipBehavior: Clip.none,
          children: [
            AnimatedSlide(
              offset: isCross ? const Offset(0, -2.4) : const Offset(0, 0),
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeOut,
              child: AnimatedOpacity(
                opacity: isCross ? 1 : 0,
                duration: const Duration(milliseconds: 300),
                child: GestureDetector(
                  onTap: () {
                    context.pushRoute(AddFinanceRoute(type: 'Pengeluaran'));
                  },
                  child: Container(
                    height: 45,
                    width: 120,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(15),
                      border: Border.all(
                        color: const Color.fromRGBO(186, 22, 22, 1),
                        width: 1
                      )
                    ),
                    child: Row(  
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        SvgPicture.asset(
                          CustomSvg.outcome,
                          height: 22,
                          width: 22,
                        ),
                        0.width4,
                        const Text(  
                          'Pengeluaran',
                          style: TextStyle(  
                            fontSize: 12,
                            color: Color.fromRGBO(186, 22, 22, 1),
                            fontWeight: FontWeight.normal
                          )
                        )
                      ],
                    )
                  ),
                ),
              ),
            ),
            AnimatedSlide(
              offset: isCross ? const Offset(0, -1.3) : const Offset(0, 0),
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeOut,
              child: AnimatedOpacity(
                opacity: isCross ? 1 : 0,
                duration: const Duration(milliseconds: 300),
                child: GestureDetector(
                  onTap: () {
                    context.pushRoute(AddFinanceRoute(type: 'Pemasukan'));
                  },
                  child: Container(
                    height: 45,
                    width: 120,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(15),
                      border: Border.all(
                        color: CustomColors.green,
                        width: 1
                      )
                    ),
                    child: Row(  
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        SvgPicture.asset(
                          CustomSvg.income,
                          height: 22,
                          width: 22,
                        ),
                        0.width4,
                        const Text(  
                          'Pemasukan',
                          style: TextStyle(  
                            fontSize: 12,
                            color: CustomColors.green,
                            fontWeight: FontWeight.normal
                          )
                        )
                      ],
                    )
                  ),
                ),
              ),
            ),
            GestureDetector(
              onTap: _toggle,
              child: Container(  
                height: 55,
                width: 55,
                decoration: BoxDecoration(
                  color: CustomColors.primaryColor,
                  borderRadius: BorderRadius.circular(12)
                ),
                child: Center(  
                  child: AnimatedBuilder(
                    animation: _rotation,
                    builder: (_, child) {
                      return Transform.rotate(
                        angle: _rotation.value * 3.14159 * 2,
                        child: const Icon(Icons.add, color: Colors.white),
                      );
                    },
                  ),
                )
              )
            ),
          ],
        ),
      ),
    );
  }
}
