import 'dart:math';
import 'package:flutter/material.dart';

/// A very faint procedural grain layer — the subtle noise texture that
/// keeps a flat dark background from looking like a plain color fill.
/// Generated with a fixed seed so it's static (not distracting) and
/// painted once via `shouldRepaint = false`, so it costs nothing after
/// the first frame.
class GrainOverlay extends StatelessWidget {
  final double opacity;
  const GrainOverlay({super.key, this.opacity = 0.025});

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: Opacity(
        opacity: opacity,
        child: CustomPaint(painter: _GrainPainter(), size: Size.infinite),
      ),
    );
  }
}

class _GrainPainter extends CustomPainter {
  static const _seed = 42;

  @override
  void paint(Canvas canvas, Size size) {
    final random = Random(_seed);
    final paint = Paint()..color = Colors.white;
    // Density tuned for a subtle effect without being expensive to paint —
    // roughly one dot per ~90px².
    final dotCount = (size.width * size.height / 90).clamp(0, 6000).toInt();
    for (var i = 0; i < dotCount; i++) {
      final dx = random.nextDouble() * size.width;
      final dy = random.nextDouble() * size.height;
      canvas.drawRect(Rect.fromLTWH(dx, dy, 1, 1), paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
