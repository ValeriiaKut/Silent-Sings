import 'package:flutter/material.dart';
import 'package:handle_hero/bloc/camera/camera_state.dart';
import 'package:handle_hero/widgets/treasure_ui.dart';

class CameraLetterResult extends StatelessWidget {
  const CameraLetterResult({super.key, required this.state});

  final CameraState state;

  @override
  Widget build(BuildContext context) {
    final status = !state.isClassifierReady
        ? 'MODEL FAILED TO LOAD'
        : state.feedback != null
        ? state.feedback!
        : state.predictedLetter != null
        ? 'THIS LETTER IS '
        : state.hands.isNotEmpty
        ? 'RECOGNIZING...'
        : 'SHOW YOUR HAND';

    return Container(
      width: double.infinity,
      constraints: const BoxConstraints(maxWidth: 440),
      child: TreasureWindow(
        title: 'LETTER RECOGNITION',
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    status,
                    maxLines: 2,
                    style: const TextStyle(
                      color: Color(0xFFE3D9AA),
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  if (!state.isClassifierReady &&
                      state.classifierError != null) ...[
                    const SizedBox(height: 4),
                    Text(
                      state.classifierError!,
                      maxLines: 6,
                      overflow: TextOverflow.clip,
                      style: const TextStyle(
                        color: Color(0xFFC78B6D),
                        fontFamily: null,
                        fontSize: 10,
                        fontWeight: FontWeight.normal,
                      ),
                    ),
                  ],
                ],
              ),
            ),
            const SizedBox(width: 12),
            Text(
              state.predictedLetter ?? (state.isClassifierReady ? '—' : '!'),
              style: TextStyle(
                color: state.isClassifierReady
                    ? const Color(0xFFD1C27E)
                    : const Color(0xFFC78B6D),
                fontSize: 30,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
