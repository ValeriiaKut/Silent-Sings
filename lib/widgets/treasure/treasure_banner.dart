import 'package:flutter/material.dart';
import 'package:handle_hero/widgets/treasure/pixel_cut_clipper.dart';

class TreasureBanner extends StatelessWidget {
  const TreasureBanner({
    super.key,
    required this.title,
    this.backgroundColor = const Color(0xFF617347),
  });

  final String title;
  final Color backgroundColor;

  @override
  Widget build(BuildContext context) {
    return ClipPath(
      clipper: const PixelCutClipper(cut: 9),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
        decoration: BoxDecoration(
          color: backgroundColor,
          border: Border.all(color: const Color(0xFF25291F), width: 4),
        ),
        child: FittedBox(
          fit: BoxFit.scaleDown,
          child: Text(
            title.toUpperCase(),
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Color(0xFFD1C27E),
              fontSize: 13,
              fontWeight: FontWeight.w900,
              letterSpacing: 1,
              shadows: [Shadow(color: Color(0xFF25291F), offset: Offset(1, 2))],
            ),
          ),
        ),
      ),
    );
  }
}
