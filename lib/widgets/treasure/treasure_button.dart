import 'package:flutter/material.dart';
import 'package:handle_hero/widgets/treasure/pixel_cut_clipper.dart';
import 'package:handle_hero/widgets/treasure/treasure_button_tone.dart';

class TreasureButton extends StatelessWidget {
  const TreasureButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.tone = TreasureButtonTone.green,
    this.icon,
    this.outlinedLabel = false,
    this.labelFontSize = 10,
    this.labelColor = const Color(0xFFE3D9AA),
    this.labelShadow = true,
  });

  final String label;
  final VoidCallback? onPressed;
  final TreasureButtonTone tone;
  final IconData? icon;
  final bool outlinedLabel;
  final double labelFontSize;
  final Color labelColor;
  final bool labelShadow;

  @override
  Widget build(BuildContext context) {
    final color = switch (tone) {
      TreasureButtonTone.green => const Color(0xFF637B48),
      TreasureButtonTone.red => const Color(0xFF8C5145),
      TreasureButtonTone.wood => const Color(0xFF617347),
    };
    return ClipPath(
      clipper: const PixelCutClipper(cut: 7),
      child: Material(
        color: onPressed == null ? const Color(0xFF46483B) : color,
        child: InkWell(
          onTap: onPressed,
          child: Container(
            constraints: const BoxConstraints(minHeight: 46),
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
            decoration: BoxDecoration(
              border: Border.all(color: const Color(0xFF25291F), width: 4),
              boxShadow: const [
                BoxShadow(color: Color(0xFFAFA985), offset: Offset(0, -2)),
              ],
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (icon != null) ...[
                  Icon(icon, color: const Color(0xFFE3D9AA), size: 18),
                  const SizedBox(width: 7),
                ],
                Flexible(
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: _ButtonLabel(
                      text: label.toUpperCase(),
                      outlined: outlinedLabel,
                      fontSize: labelFontSize,
                      color: labelColor,
                      showShadow: labelShadow,
                      ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ButtonLabel extends StatelessWidget {
  const _ButtonLabel({
    required this.text,
    required this.outlined,
    required this.fontSize,
    required this.color,
    required this.showShadow,
  });

  final String text;
  final bool outlined;
  final double fontSize;
  final Color color;
  final bool showShadow;

  @override
  Widget build(BuildContext context) {
    final baseStyle = TextStyle(
      color: color,
      fontSize: fontSize,
      fontWeight: FontWeight.w900,
      letterSpacing: .5,
      shadows: showShadow
          ? const [Shadow(color: Color(0xFF25291F), offset: Offset(1, 2))]
          : const [],
    );
    final fill = Text(text, textAlign: TextAlign.center, style: baseStyle);
    if (!outlined) return fill;
    return Stack(
      alignment: Alignment.center,
      children: [
        Text(
          text,
          textAlign: TextAlign.center,
          style: baseStyle.copyWith(
            color: null,
            shadows: const [],
            foreground: Paint()
              ..style = PaintingStyle.stroke
              ..strokeWidth = 3
              ..color = Colors.black,
          ),
        ),
        fill,
      ],
    );
  }
}
