import 'package:flutter/material.dart';
import 'package:handle_hero/widgets/treasure_ui.dart';

class CameraFreePracticePanel extends StatelessWidget {
  const CameraFreePracticePanel({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      constraints: const BoxConstraints(maxWidth: 440),
      child: TreasureWindow(
        title: 'SPIRIT STRENGTHENING',
        child: const Row(
          children: [
            Expanded(
              child: Text(
                'SHOW ANY LETTER SIGN',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Color(0xFFE3D9AA),
                  fontSize: 10,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
