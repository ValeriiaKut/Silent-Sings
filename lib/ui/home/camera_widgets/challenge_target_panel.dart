import 'package:flutter/material.dart';
import 'package:handle_hero/bloc/camera/camera_state.dart';
import 'package:handle_hero/widgets/treasure_ui.dart';

class CameraChallengeTargetPanel extends StatelessWidget {
  const CameraChallengeTargetPanel({super.key, required this.state});

  final CameraState state;

  @override
  Widget build(BuildContext context) {
    final total = state.challengeLetters.length;
    final displayedQuestion = total == 0
        ? 0
        : (state.questionIndex + 1).clamp(1, total).toInt();

    return Container(
      width: double.infinity,
      constraints: const BoxConstraints(maxWidth: 440),
      child: TreasureWindow(
        title: 'CURRENT LETTER',
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
          child: Row(
            children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text(
                    'SHOW THE SIGN FOR',
                    style: TextStyle(
                      color: Color(0xFFE3D9AA),
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    state.targetLetter ?? '✓',
                    style: const TextStyle(
                      color: Color(0xFFD1C27E),
                      fontSize: 34,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ],
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  'LETTER $displayedQuestion / $total',
                  style: const TextStyle(
                    color: Color(0xFFE3D9AA),
                    fontSize: 9,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    for (var index = 0; index < total; index++)
                      Container(
                        width: 20,
                        height: 8,
                        margin: const EdgeInsets.only(left: 3),
                        color: index < state.questionIndex
                            ? const Color(0xFFD1C27E)
                            : const Color(0xFF7C806C),
                      ),
                  ],
                ),
              ],
            ),
            ],
          ),
        ),
      ),
    );
  }
}
