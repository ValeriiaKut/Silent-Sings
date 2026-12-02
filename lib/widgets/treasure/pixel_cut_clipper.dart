import 'package:flutter/material.dart';

class PixelCutClipper extends CustomClipper<Path> {
  const PixelCutClipper({required this.cut});

  final double cut;

  @override
  Path getClip(Size size) => Path()
    ..moveTo(cut, 0)
    ..lineTo(size.width - cut, 0)
    ..lineTo(size.width - cut, cut)
    ..lineTo(size.width, cut)
    ..lineTo(size.width, size.height - cut)
    ..lineTo(size.width - cut, size.height - cut)
    ..lineTo(size.width - cut, size.height)
    ..lineTo(cut, size.height)
    ..lineTo(cut, size.height - cut)
    ..lineTo(0, size.height - cut)
    ..lineTo(0, cut)
    ..lineTo(cut, cut)
    ..close();

  @override
  bool shouldReclip(covariant PixelCutClipper oldClipper) =>
      oldClipper.cut != cut;
}
