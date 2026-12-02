import 'package:flutter/material.dart';

class PixelHeart extends StatelessWidget {
  const PixelHeart({
    super.key,
    required this.filled,
    this.size = 36,
  });

  final bool filled;
  final double size;

  static const _cols = 11;
  static const _rows = 10;


  static const _pixels = [
    [0, 1, 1, 1, 0, 0, 0, 1, 1, 1, 0],
    [1, 2, 3, 2, 1, 0, 1, 2, 2, 2, 1],
    [1, 3, 2, 2, 2, 1, 2, 2, 2, 2, 1],
    [1, 2, 2, 2, 2, 2, 2, 2, 2, 2, 1],
    [1, 2, 2, 2, 2, 2, 2, 2, 2, 2, 1],
    [0, 1, 2, 2, 2, 2, 2, 2, 2, 1, 0],
    [0, 0, 1, 2, 2, 2, 2, 2, 1, 0, 0],
    [0, 0, 0, 1, 2, 2, 2, 1, 0, 0, 0],
    [0, 0, 0, 0, 1, 2, 1, 0, 0, 0, 0],
    [0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0],
  ];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size * (_rows / _cols),
      child: CustomPaint(
        painter: _PixelHeartPainter(filled: filled),
      ),
    );
  }
}

class _PixelHeartPainter extends CustomPainter {
  const _PixelHeartPainter({required this.filled});

  final bool filled;

  static const _outline = Color(0xFF532D2C);
  static const _fill = Color(0xFFEB514F);
  static const _highlight = Color(0xFFFFA49A);
  static const _empty = Color(0xFFAA514D);

  @override
  void paint(Canvas canvas, Size size) {
    final pixelW = size.width / PixelHeart._cols;
    final pixelH = size.height / PixelHeart._rows;
    final paint = Paint()..isAntiAlias = false;

    for (var y = 0; y < PixelHeart._rows; y++) {
      for (var x = 0; x < PixelHeart._cols; x++) {
        final cell = PixelHeart._pixels[y][x];
        if (cell == 0) continue;

        if (!filled) {
          if (cell != 1) continue;
          paint.color = _empty;
        } else {
          paint.color = switch (cell) {
            1 => _outline,
            3 => _highlight,
            _ => _fill,
          };
        }

        canvas.drawRect(
          Rect.fromLTWH(x * pixelW, y * pixelH, pixelW, pixelH),
          paint,
        );
      }
    }
  }

  @override
  bool shouldRepaint(covariant _PixelHeartPainter oldDelegate) {
    return oldDelegate.filled != filled;
  }
}
