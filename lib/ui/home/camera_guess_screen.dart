import 'dart:io';

import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:handle_hero/bloc/camera/camera_bloc.dart';
import 'package:handle_hero/bloc/camera/camera_event.dart';
import 'package:handle_hero/bloc/camera/camera_state.dart';
import 'package:handle_hero/bloc/home/home_bloc.dart';
import 'package:handle_hero/bloc/home/home_event.dart';
import 'package:handle_hero/data/camera_service.dart';
import 'package:handle_hero/utils/my_images.dart';
import 'package:handle_hero/ui/home/camera_widgets/challenge_end_overlay.dart';
import 'package:handle_hero/ui/home/camera_widgets/challenge_target_panel.dart';
import 'package:handle_hero/ui/home/camera_widgets/free_practice_panel.dart';
import 'package:handle_hero/ui/home/camera_widgets/hand_landmarks_painter.dart';
import 'package:handle_hero/ui/home/camera_widgets/letter_result.dart';
import 'package:handle_hero/ui/home/camera_widgets/preview_frame.dart';
import 'package:handle_hero/ui/home/camera_widgets/switch_camera_button.dart';
import 'package:handle_hero/widgets/lives_bar.dart';

class CameraGuessScreen extends StatelessWidget {
  const CameraGuessScreen({
    super.key,
    required this.challengeIndex,
    this.practiceMode = false,
  });

  final int challengeIndex;
  final bool practiceMode;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => CameraBloc(
        CameraService(),
        challengeIndex: challengeIndex,
        practiceMode: practiceMode,
      )..add(CameraStarted()),
      child: _CameraGuessView(
        challengeIndex: challengeIndex,
        practiceMode: practiceMode,
      ),
    );
  }
}

class _CameraGuessView extends StatefulWidget {
  const _CameraGuessView({
    required this.challengeIndex,
    required this.practiceMode,
  });

  final int challengeIndex;
  final bool practiceMode;

  @override
  State<_CameraGuessView> createState() => _CameraGuessViewState();
}

class _CameraGuessViewState extends State<_CameraGuessView>
    with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    context.read<CameraBloc>().add(CameraLifecycleChanged(state));
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => BlocConsumer<CameraBloc, CameraState>(
    listenWhen: (previous, current) =>
        !previous.isChallengeComplete && current.isChallengeComplete,
    listener: (context, state) {
      if (!widget.practiceMode && state.isChallengeComplete) {
        context.read<HomeBloc>().add(CoinsEarned(50));
      }
    },
    builder: _buildCameraScreen,
  );

  Widget _buildCameraScreen(BuildContext context, CameraState state) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(MyImages.backStone, fit: BoxFit.cover),
          ),
          SafeArea(
            child: Column(
              children: [
                _challengeHeader(context, state),
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 2, 20, 12),
                  child: widget.practiceMode
                      ? const CameraFreePracticePanel()
                      : CameraChallengeTargetPanel(state: state),
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(20, 0, 20, 10),
                    child: LayoutBuilder(
                      builder: (context, constraints) => Center(
                        child: ConstrainedBox(
                          constraints: const BoxConstraints(maxWidth: 440),
                          child: SizedBox(
                            width: constraints.maxWidth,
                            height: constraints.maxHeight,
                            child: CameraPreviewFrame(
                              child: _cameraContent(context, state),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 0, 20, 4),
                  child: CameraLetterResult(state: state),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 8, 20, 18),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      CameraSwitchButton(
                        icon: Icons.cameraswitch,
                        label: 'SWITCH CAMERA',
                        onPressed: state.canSwitchCamera
                            ? () => context.read<CameraBloc>().add(
                                CameraSwitchRequested(),
                              )
                            : null,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          if (state.isChallengeOver)
            CameraChallengeEndOverlay(
              isSuccess: state.isChallengeComplete,
              challengeIndex: widget.challengeIndex,
              onRetry: () =>
                  context.read<CameraBloc>().add(CameraChallengeRestarted()),
              onExit: () => Navigator.pop(context),
            ),
        ],
      ),
    );
  }

  Widget _challengeHeader(BuildContext context, CameraState state) {
    final letterRange = switch (widget.challengeIndex) {
      0 => 'A–I',
      1 => 'A–R',
      _ => 'A–Y',
    };
    return Padding(
      padding: const EdgeInsets.fromLTRB(8, 2, 14, 6),
      child: SizedBox(
        height: 48,
        child: Row(
          children: [
            if (widget.practiceMode)
              const SizedBox(width: 52, height: 48)
            else
              InkWell(
                onTap: () => Navigator.pop(context),
                child: const SizedBox(
                  width: 52,
                  height: 48,
                  child: Center(child: PixelBackArrow(size: 28)),
                ),
              ),
            Expanded(
              child: widget.practiceMode
                  ? const SizedBox.shrink()
                  : Stack(
                      alignment: Alignment.center,
                      children: [
                        Text(
                          "GODS' TRIAL ${widget.challengeIndex + 1} · $letterRange",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                            foreground: Paint()
                              ..style = PaintingStyle.stroke
                              ..strokeWidth = 3
                              ..color = Color(0xFF286D91),
                          ),
                        ),
                        Text(
                          "GODS' TRIAL ${widget.challengeIndex + 1} · $letterRange",
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            color: Color(0xFF65C8E8),
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
            ),
            const SizedBox(width: 52),
          ],
        ),
      ),
    );
  }

  Widget _cameraContent(BuildContext context, CameraState state) {
    if (state.photo != null) {
      return Image.file(File(state.photo!.path), fit: BoxFit.cover);
    }
    final controller = context.read<CameraBloc>().cameraController;
    if (state.isLoading ||
        !state.isCameraReady ||
        controller == null ||
        !controller.value.isInitialized) {
      return Center(
        child: state.error == null
            ? const CircularProgressIndicator(color: Color(0xFF414536))
            : Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      state.error!,
                      textAlign: TextAlign.center,
                      style: const TextStyle(color: Color(0xFF414536)),
                    ),
                    const SizedBox(height: 12),
                    TextButton(
                      onPressed: () => context.read<CameraBloc>().add(
                        CameraRetryRequested(),
                      ),
                      child: const Text('Retry the rite'),
                    ),
                  ],
                ),
              ),
      );
    }

    final previewSize = controller.value.previewSize!;
    final previewWidth = previewSize.height;
    final previewHeight = previewSize.width;
    return ClipRect(
      child: FittedBox(
        fit: BoxFit.cover,
        child: SizedBox(
          width: previewWidth,
          height: previewHeight,
          child: Stack(
            fit: StackFit.expand,
            children: [
              CameraPreview(controller),
              if (state.hands.isNotEmpty && state.detectionSize != null)
                CustomPaint(
                  painter: CameraHandLandmarksPainter(
                    hands: state.hands,
                    isFrontCamera: state.isFrontCamera,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
