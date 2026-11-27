import 'package:flutter/material.dart';
import '../../app/theme.dart';

/// A soft radial glow that follows the cursor within its bounds — the
/// "spotlight" effect used behind hero copy on a lot of dark-themed
/// portfolios. Purely decorative: `IgnorePointer` so it never intercepts
/// clicks meant for the real content stacked above it, and it's inert on
/// touch devices (no hover = glow just sits at its default position).
class CursorSpotlight extends StatefulWidget {
  final Widget child;
  final Color color;
  final double radius;

  const CursorSpotlight({
    super.key,
    required this.child,
    this.color = AppColors.goldAccent,
    this.radius = 420,
  });

  @override
  State<CursorSpotlight> createState() => _CursorSpotlightState();
}

class _CursorSpotlightState extends State<CursorSpotlight> {
  Offset? _position;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onHover: (event) => setState(() => _position = event.localPosition),
      onExit: (_) => setState(() => _position = null),
      child: Stack(
        children: [
          Positioned.fill(
            child: IgnorePointer(
              child: AnimatedOpacity(
                duration: const Duration(milliseconds: 250),
                opacity: _position != null ? 1 : 0,
                child: _position == null
                    ? const SizedBox.shrink()
                    : Align(
                        alignment: Alignment.topLeft,
                        child: Transform.translate(
                          offset: _position! - Offset(widget.radius, widget.radius),
                          child: Container(
                            width: widget.radius * 2,
                            height: widget.radius * 2,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              gradient: RadialGradient(
                                colors: [
                                  widget.color.withOpacity(0.10),
                                  widget.color.withOpacity(0.0),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
              ),
            ),
          ),
          widget.child,
        ],
      ),
    );
  }
}
