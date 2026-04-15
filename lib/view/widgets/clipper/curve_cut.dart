import 'package:flutter/material.dart';

class CurveCut extends CustomClipper<Path> {
  final double curve;

  const CurveCut({
    this.curve = 75
  });

  @override
  Path getClip(Size size) {
    Path path = Path();
    path.lineTo(0, size.height - curve);
    path.quadraticBezierTo(
      size.width / 2, size.height,
      size.width, size.height - curve,
    );
    path.lineTo(size.width, 0);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}
