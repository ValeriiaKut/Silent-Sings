import 'package:flutter/material.dart';
import 'package:handle_hero/widgets/treasure/pixel_cut_clipper.dart';

class TreasureLabel extends StatelessWidget {
  const TreasureLabel({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
  });

  final Widget child;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    return ClipPath(
      clipper: const PixelCutClipper(cut: 7),
      child: Container(
        padding: padding,
        decoration: BoxDecoration(
          color: const Color(0xFF8C5145),
          border: Border.all(color: const Color(0xFF25291F), width: 4),
          boxShadow: const [
            BoxShadow(color: Color(0xFFAFA985), offset: Offset(0, -2)),
          ],
        ),
        child: child,
      ),
    );
  }
}
