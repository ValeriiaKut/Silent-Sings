import 'package:flutter/material.dart';
import 'package:handle_hero/widgets/treasure/treasure_banner.dart';

class TreasureWindow extends StatelessWidget {
  const TreasureWindow({
    super.key,
    required this.child,
    this.title,
    this.showFrame = true,
    this.backgroundColor = const Color(0xFF34382D),
    this.titleBackgroundColor = const Color(0xFF617347),
  });

  final Widget child;
  final String? title;
  final bool showFrame;
  final Color backgroundColor;
  final Color titleBackgroundColor;

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: showFrame ? _TreasureFramePainter(backgroundColor) : null,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final inset = (constraints.maxWidth * .035).clamp(10.0, 18.0);
          return Padding(
            padding: EdgeInsets.all(inset),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (title != null) ...[
                  TreasureBanner(
                    title: title!,
                    backgroundColor: titleBackgroundColor,
                  ),
                  SizedBox(height: (inset * .75).clamp(8.0, 14.0)),
                ],
                child,
              ],
            ),
          );
        },
      ),
    );
  }
}

class _TreasureFramePainter extends CustomPainter {
  const _TreasureFramePainter(this.backgroundColor);

  final Color backgroundColor;

  @override
  void paint(Canvas canvas, Size size) {
    Path polygon(Rect rect, double cut) => Path()
      ..moveTo(rect.left + cut, rect.top)
      ..lineTo(rect.right - cut, rect.top)
      ..lineTo(rect.right - cut, rect.top + cut)
      ..lineTo(rect.right, rect.top + cut)
      ..lineTo(rect.right, rect.bottom - cut)
      ..lineTo(rect.right - cut, rect.bottom - cut)
      ..lineTo(rect.right - cut, rect.bottom)
      ..lineTo(rect.left + cut, rect.bottom)
      ..lineTo(rect.left + cut, rect.bottom - cut)
      ..lineTo(rect.left, rect.bottom - cut)
      ..lineTo(rect.left, rect.top + cut)
      ..lineTo(rect.left + cut, rect.top + cut)
      ..close();

    canvas.drawPath(
      polygon(Offset.zero & size, 12),
      Paint()..color = const Color(0xFF25291F),
    );
    canvas.drawPath(
      polygon(Rect.fromLTWH(5, 5, size.width - 10, size.height - 10), 9),
      Paint()..color = const Color(0xFF7C806C),
    );
    canvas.drawPath(
      polygon(Rect.fromLTWH(10, 10, size.width - 20, size.height - 20), 7),
      Paint()..color = backgroundColor,
    );
    final rivet = Paint()..color = const Color(0xFFD1C27E);
    for (final point in <Offset>[
      const Offset(5, 15),
      Offset(size.width - 8, 15),
      Offset(5, size.height - 15),
      Offset(size.width - 8, size.height - 15),
    ]) {
      canvas.drawRect(Rect.fromLTWH(point.dx, point.dy, 3, 3), rivet);
    }
  }

  @override
  bool shouldRepaint(covariant _TreasureFramePainter oldDelegate) =>
      oldDelegate.backgroundColor != backgroundColor;
}
