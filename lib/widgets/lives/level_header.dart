import 'package:flutter/material.dart';
import 'package:handle_hero/widgets/lives/lives_bar.dart';
import 'package:handle_hero/widgets/lives/pixel_back_arrow.dart';

class LevelHeader extends StatelessWidget {
  const LevelHeader({
    super.key,
    required this.onBack,
    this.top = 40,
    this.heartSize = 36,
  });

  final VoidCallback onBack;
  final double top;
  final double heartSize;

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: top,
      left: 16,
      right: 16,
      child: SizedBox(
        height: 48,
        child: Stack(
          alignment: Alignment.center,
          children: [
            Center(
              child: Transform.translate(
                offset: const Offset(-8, 0),
                child: LivesBar(heartSize: heartSize),
              ),
            ),
            Align(
              alignment: Alignment.centerLeft,
              child: InkWell(
                onTap: onBack,
                child: const SizedBox(
                  width: 48,
                  height: 48,
                  child: Center(child: PixelBackArrow(size: 32)),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
