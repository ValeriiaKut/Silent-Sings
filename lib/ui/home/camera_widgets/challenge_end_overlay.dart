import 'package:flutter/material.dart';
import 'package:handle_hero/utils/my_images.dart';
import 'package:handle_hero/widgets/treasure_ui.dart';

class CameraChallengeEndOverlay extends StatelessWidget {
  const CameraChallengeEndOverlay({
    super.key,
    required this.isSuccess,
    required this.challengeIndex,
    required this.onRetry,
    required this.onExit,
  });

  final bool isSuccess;
  final int challengeIndex;
  final VoidCallback onRetry;
  final VoidCallback onExit;

  @override
  Widget build(BuildContext context) {
    return Positioned.fill(
      child: ColoredBox(
        color: const Color(0xAA25291F),
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 380),
              child: TreasureWindow(
                title: isSuccess ? 'Trial Complete' : 'Trial Failed',
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Image.asset(
                      isSuccess ? MyImages.success : MyImages.lose,
                      width: 90,
                    ),
                    const SizedBox(height: 12),
                    Text(
                      isSuccess
                          ? 'ALL FIVE SIGNS MASTERED!'
                          : 'THE GODS DEMAND ANOTHER ATTEMPT',
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: Color(0xFFE3D9AA),
                        fontSize: 11,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      isSuccess
                          ? 'You mastered all 5 signs. +50 COINS!'
                          : 'The trial awaits your return.',
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: Color(0xFFE3D9AA),
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 18),
                    Wrap(
                      alignment: WrapAlignment.center,
                      spacing: 10,
                      runSpacing: 10,
                      children: [
                        TreasureButton(
                          label: 'RETRY THE TRIAL',
                          onPressed: onRetry,
                          tone: TreasureButtonTone.green,
                          icon: Icons.replay,
                          labelColor: Colors.black,
                          labelShadow: false,
                        ),
                        TreasureButton(
                          label: 'BACK TO MAP',
                          onPressed: onExit,
                          tone: TreasureButtonTone.red,
                          icon: Icons.map,
                          labelColor: Colors.black,
                          labelShadow: false,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
