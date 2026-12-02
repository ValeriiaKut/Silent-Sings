import 'package:flutter/material.dart';

class CameraPreviewFrame extends StatelessWidget {
  const CameraPreviewFrame({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: double.infinity,
      decoration: const BoxDecoration(
        color: Color(0xFF7C806C),
        boxShadow: [BoxShadow(color: Color(0xFF25291F), offset: Offset(0, 8))],
      ),
      padding: const EdgeInsets.all(8),
      child: CustomPaint(
        foregroundPainter: _CameraPreviewFramePainter(),
        child: Container(
          color: const Color(0xFF34382D),
          padding: const EdgeInsets.all(5),
          child: ClipRect(child: child),
        ),
      ),
    );
  }
}

class _CameraPreviewFramePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    const dark = Color(0xFF25291F);
    const gold = Color(0xFFE3D9AA);
    final darkLine = Paint()
      ..color = dark
      ..strokeWidth = 4
      ..strokeCap = StrokeCap.square
      ..style = PaintingStyle.stroke;
    final goldLine = Paint()
      ..color = gold
      ..strokeWidth = 2
      ..strokeCap = StrokeCap.square
      ..style = PaintingStyle.stroke;

    const inset = 12.0;
    const arm = 28.0;
    const cut = 9.0;
    final corners = <Path>[
      Path()
        ..moveTo(inset, inset + arm)
        ..lineTo(inset, inset + cut)
        ..lineTo(inset + cut, inset)
        ..lineTo(inset + arm, inset),
      Path()
        ..moveTo(size.width - inset - arm, inset)
        ..lineTo(size.width - inset - cut, inset)
        ..lineTo(size.width - inset, inset + cut)
        ..lineTo(size.width - inset, inset + arm),
      Path()
        ..moveTo(inset, size.height - inset - arm)
        ..lineTo(inset, size.height - inset - cut)
        ..lineTo(inset + cut, size.height - inset)
        ..lineTo(inset + arm, size.height - inset),
      Path()
        ..moveTo(size.width - inset - arm, size.height - inset)
        ..lineTo(size.width - inset - cut, size.height - inset)
        ..lineTo(size.width - inset, size.height - inset - cut)
        ..lineTo(size.width - inset, size.height - inset - arm),
    ];

    for (final path in corners) {
      canvas.drawPath(path, darkLine);
      canvas.drawPath(path, goldLine);
    }

    final markerPaint = Paint()..color = dark;
    for (final point in <Offset>[
      const Offset(inset + 5, inset + 5),
      Offset(size.width - inset - 5, inset + 5),
      Offset(inset + 5, size.height - inset - 5),
      Offset(size.width - inset - 5, size.height - inset - 5),
    ]) {
      canvas.drawRect(Rect.fromLTWH(point.dx, point.dy, 4, 4), markerPaint);
    }
  }

  @override
  bool shouldRepaint(covariant _CameraPreviewFramePainter oldDelegate) => false;
}
