import 'package:flutter/material.dart';

class PixelBackArrow extends StatelessWidget {
  const PixelBackArrow({super.key, this.size = 28});

  final double size;

  static const _pixels = [
    [0, 0, 0, 1, 0, 0, 0, 0, 0],
    [0, 0, 1, 1, 0, 0, 0, 0, 0],
    [0, 1, 1, 1, 0, 0, 0, 0, 0],
    [1, 1, 1, 1, 1, 1, 1, 1, 1],
    [0, 1, 1, 1, 0, 0, 0, 0, 0],
    [0, 0, 1, 1, 0, 0, 0, 0, 0],
    [0, 0, 0, 1, 0, 0, 0, 0, 0],
  ];

  @override
  Widget build(BuildContext context) => SizedBox(
        width: size,
        height: size,
        child: CustomPaint(painter: _PixelBackArrowPainter()),
      );
}

class _PixelBackArrowPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFFE3D9AA)
      ..isAntiAlias = false;
    final cellW = size.width / 9;
    final cellH = size.height / 7;
    for (var y = 0; y < 7; y++) {
      for (var x = 0; x < 9; x++) {
        if (PixelBackArrow._pixels[y][x] == 1) {
          canvas.drawRect(
            Rect.fromLTWH(x * cellW, y * cellH, cellW, cellH),
            paint,
          );
        }
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
