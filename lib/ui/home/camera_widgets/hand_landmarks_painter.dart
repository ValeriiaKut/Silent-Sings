import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:hand_detection/hand_detection.dart' as hand;

class CameraHandLandmarksPainter extends CustomPainter {
  const CameraHandLandmarksPainter({
    required this.hands,
    required this.isFrontCamera,
  });

  final List<hand.Hand> hands;
  final bool isFrontCamera;

  @override
  void paint(Canvas canvas, Size size) {
    if (hands.isEmpty) return;
    final first = hands.first;
    final sourceWidth = first.imageWidth.toDouble();
    final sourceHeight = first.imageHeight.toDouble();
    if (sourceWidth <= 0 || sourceHeight <= 0) return;

    final scale = math.max(
      size.width / sourceWidth,
      size.height / sourceHeight,
    );
    final offsetX = (size.width - sourceWidth * scale) / 2;
    final offsetY = (size.height - sourceHeight * scale) / 2;
    Offset map(hand.HandLandmark point) {
      final x = point.x * scale + offsetX;
      return Offset(
        isFrontCamera ? size.width - x : x,
        point.y * scale + offsetY,
      );
    }

    final linePaint = Paint()
      ..color = const Color(0xFFE3D9AA)
      ..strokeWidth = 5
      ..strokeCap = StrokeCap.square
      ..isAntiAlias = false;
    final shadowPaint = Paint()
      ..color = const Color(0xFF25291F)
      ..strokeWidth = 9
      ..strokeCap = StrokeCap.square
      ..isAntiAlias = false;
    final pointPaint = Paint()
      ..color = const Color(0xFFD1C27E)
      ..isAntiAlias = false;
    final pointBorderPaint = Paint()
      ..color = const Color(0xFF25291F)
      ..isAntiAlias = false;

    for (final detectedHand in hands) {
      for (final connection in hand.handLandmarkConnections) {
        final start = detectedHand.getLandmark(connection[0]);
        final end = detectedHand.getLandmark(connection[1]);
        if (start == null || end == null) continue;
        canvas.drawLine(map(start), map(end), shadowPaint);
        canvas.drawLine(map(start), map(end), linePaint);
      }
      for (final landmark in detectedHand.landmarks) {
        if (landmark.visibility < 0.4) continue;
        final center = map(landmark);
        final rect = Rect.fromCenter(center: center, width: 13, height: 13);
        canvas.drawRect(rect, pointBorderPaint);
        canvas.drawRect(rect.deflate(3), pointPaint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant CameraHandLandmarksPainter oldDelegate) =>
      oldDelegate.hands != hands || oldDelegate.isFrontCamera != isFrontCamera;
}
