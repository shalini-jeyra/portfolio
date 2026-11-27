import 'dart:math' as math;
import 'package:flutter/material.dart';

/// Subtle 3D tilt that follows the cursor — the "magnetic card" effect
/// common on Awwwards-style portfolios. Desktop/mouse only: on touch
/// devices there's no hover, so this degrades to a plain child with zero
/// overhead (`MouseRegion` simply never fires `onHover` there).
///
/// Intentionally restrained — a couple of degrees of rotation and a small
/// scale-up, not the full disorienting tilt some sites use. This should
/// feel like the card is responding to you, not like a gimmick.
class TiltOnHover extends StatefulWidget {
  final Widget child;
  final double maxTiltDegrees;
  final double hoverScale;

  const TiltOnHover({
    super.key,
    required this.child,
    this.maxTiltDegrees = 4,
    this.hoverScale = 1.01,
  });

  @override
  State<TiltOnHover> createState() => _TiltOnHoverState();
}

class _TiltOnHoverState extends State<TiltOnHover> {
  Offset _pointer = Offset.zero; // normalized -1..1 within the widget
  bool _hovering = false;

  void _updatePointer(PointerEvent event, Size size) {
    final dx = (event.localPosition.dx / size.width) * 2 - 1;
    final dy = (event.localPosition.dy / size.height) * 2 - 1;
    setState(() => _pointer = Offset(dx.clamp(-1, 1), dy.clamp(-1, 1)));
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final size = Size(constraints.maxWidth, constraints.maxHeight);
        final rotateX = -_pointer.dy * widget.maxTiltDegrees * math.pi / 180;
        final rotateY = _pointer.dx * widget.maxTiltDegrees * math.pi / 180;

        return MouseRegion(
          onEnter: (_) => setState(() => _hovering = true),
          onExit: (_) => setState(() {
            _hovering = false;
            _pointer = Offset.zero;
          }),
          onHover: (event) => _updatePointer(event, size),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 150),
            curve: Curves.easeOut,
            transformAlignment: Alignment.center,
            transform: Matrix4.identity()
              ..setEntry(3, 2, 0.001) // perspective
              ..rotateX(_hovering ? rotateX : 0)
              ..rotateY(_hovering ? rotateY : 0)
              ..scale(_hovering ? widget.hoverScale : 1.0),
            child: widget.child,
          ),
        );
      },
    );
  }
}
