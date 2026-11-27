import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:visibility_detector/visibility_detector.dart';
import '../../app/theme.dart';
import '../../utils/responsive.dart';

// ── Section Label ────────────────────────────────────────────────────────
class SectionLabel extends StatelessWidget {
  final String text;
  const SectionLabel(this.text, {super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 32,
          height: 2,
          decoration: const BoxDecoration(gradient: AppColors.goldGradient),
        ),
        const SizedBox(width: 12),
        Text(text.toUpperCase(), style: Theme.of(context).textTheme.labelLarge),
      ],
    );
  }
}

// ── Reveal-on-scroll wrapper ─────────────────────────────────────────────
// This is a *real* scroll-triggered reveal — it only plays once the widget
// actually enters the viewport (via VisibilityDetector), not a fade that
// fires the instant the widget is built (which, for anything below the
// fold, means it's already fully visible before the user scrolls to it and
// the "animation" was invisible). Fires once; ignores subsequent
// visibility changes so scrolling back up/down doesn't replay it.
class RevealOnScroll extends StatefulWidget {
  final Widget child;
  final int delayMs;
  final double slideFrom;
  const RevealOnScroll({
    super.key,
    required this.child,
    this.delayMs = 0,
    this.slideFrom = 0.08,
  });

  @override
  State<RevealOnScroll> createState() => _RevealOnScrollState();
}

class _RevealOnScrollState extends State<RevealOnScroll> {
  bool _visible = false;
  final _key = UniqueKey();

  @override
  Widget build(BuildContext context) {
    final duration = reducedMotionAware(context, const Duration(milliseconds: 550));
    if (duration == Duration.zero) return widget.child;

    return VisibilityDetector(
      key: _key,
      onVisibilityChanged: (info) {
        if (!_visible && info.visibleFraction > 0.15) {
          setState(() => _visible = true);
        }
      },
      child: _visible
          ? widget.child
              .animate()
              .fadeIn(delay: Duration(milliseconds: widget.delayMs), duration: duration)
              .slideY(
                begin: widget.slideFrom,
                end: 0,
                delay: Duration(milliseconds: widget.delayMs),
                curve: Curves.easeOutCubic,
              )
          // Invisible placeholder before reveal — keeps layout stable and
          // avoids a pop-in once VisibilityDetector fires.
          : Opacity(opacity: 0, child: widget.child),
    );
  }
}

// ── Staggered children reveal ────────────────────────────────────────────
// Wrap a list (project cards, engineering areas, experience entries) to get
// each child fading/sliding in with an increasing delay as it enters view,
// instead of everything appearing at once.
class StaggeredReveal extends StatelessWidget {
  final List<Widget> children;
  final int staggerMs;
  final int baseDelayMs;
  const StaggeredReveal({
    super.key,
    required this.children,
    this.staggerMs = 90,
    this.baseDelayMs = 0,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (var i = 0; i < children.length; i++)
          RevealOnScroll(
            delayMs: baseDelayMs + i * staggerMs,
            child: children[i],
          ),
      ],
    );
  }
}

/// Backwards-compatible alias — kept so older call sites don't need to
/// change, but this now delegates to the real scroll-triggered version.
class AnimatedSection extends StatelessWidget {
  final Widget child;
  final int delayMs;
  const AnimatedSection({super.key, required this.child, this.delayMs = 0});

  @override
  Widget build(BuildContext context) => RevealOnScroll(delayMs: delayMs, child: child);
}

// ── Tag Chip ─────────────────────────────────────────────────────────────
// Optional `color` override turns this into a status badge — pass
// AppColors.statusExperiment / statusPersonal for the meaningful cases,
// leave it default for plain descriptive tags (stack names, role tags).
class TagChip extends StatelessWidget {
  final String label;
  final Color? color;
  const TagChip(this.label, {super.key, this.color});

  @override
  Widget build(BuildContext context) {
    final c = color ?? AppColors.goldAccent;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: c.withOpacity(0.12),
        borderRadius: BorderRadius.circular(AppRadii.card),
        border: Border.all(color: c.withOpacity(0.3)),
      ),
      child: Text(
        label,
        style: Theme.of(context).textTheme.labelLarge?.copyWith(
              color: c,
              fontSize: 11,
            ),
      ),
    );
  }
}

/// Base for the button variants below — wraps content in `Material` +
/// `InkWell` (not a bare `GestureDetector`) so it's focusable, shows a
/// visible focus ring, and activates on Enter/Space, not just mouse click.
class _AccessibleButton extends StatelessWidget {
  final Widget child;
  final VoidCallback? onTap;
  final String semanticLabel;
  final BorderRadius borderRadius;
  final Color? overlayColor;

  const _AccessibleButton({
    required this.child,
    required this.onTap,
    required this.semanticLabel,
    required this.borderRadius,
    this.overlayColor,
  });

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: semanticLabel,
      child: Material(
        color: Colors.transparent,
        borderRadius: borderRadius,
        child: InkWell(
          onTap: onTap,
          borderRadius: borderRadius,
          focusColor: AppColors.focusRing.withOpacity(0.18),
          hoverColor: (overlayColor ?? AppColors.goldAccent).withOpacity(0.08),
          child: child,
        ),
      ),
    );
  }
}

// ── Primary Button ──────────────────────────────────────────────────────
class PrimaryButton extends StatelessWidget {
  final String label;
  final VoidCallback? onTap;
  final IconData? icon;
  const PrimaryButton({super.key, required this.label, this.onTap, this.icon});

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(AppRadii.card);
    return _AccessibleButton(
      onTap: onTap,
      semanticLabel: label,
      borderRadius: radius,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
        decoration: BoxDecoration(
          gradient: AppColors.goldGradient,
          borderRadius: radius,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (icon != null) ...[
              Icon(icon, size: 16, color: AppColors.background),
              const SizedBox(width: 8),
            ],
            Text(
              label,
              style: const TextStyle(
                color: AppColors.background,
                fontWeight: FontWeight.w700,
                fontSize: 14,
                letterSpacing: 0.3,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Ghost Button ─────────────────────────────────────────────────────────
class GhostButton extends StatelessWidget {
  final String label;
  final VoidCallback? onTap;
  final IconData? icon;
  const GhostButton({super.key, required this.label, this.onTap, this.icon});

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(AppRadii.card);
    return _AccessibleButton(
      onTap: onTap,
      semanticLabel: label,
      borderRadius: radius,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
        decoration: BoxDecoration(
          borderRadius: radius,
          border: Border.all(color: AppColors.cardBorder),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (icon != null) ...[
              Icon(icon, size: 16, color: AppColors.offWhiteMuted),
              const SizedBox(width: 8),
            ],
            Text(
              label,
              style: const TextStyle(
                color: AppColors.offWhiteMuted,
                fontWeight: FontWeight.w600,
                fontSize: 14,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Nav Item ─────────────────────────────────────────────────────────────
// Animated underline that slides in on the active section — the scrollspy
// indicator pattern, not just a hover color swap.
class NavItem extends StatelessWidget {
  final String label;
  final VoidCallback onTap;
  final bool active;
  const NavItem({super.key, required this.label, required this.onTap, this.active = false});

  @override
  Widget build(BuildContext context) {
    return _AccessibleButton(
      onTap: onTap,
      semanticLabel: label,
      borderRadius: BorderRadius.circular(AppRadii.card),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              label,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: active ? AppColors.goldAccent : AppColors.offWhiteMuted,
                    fontWeight: active ? FontWeight.w600 : FontWeight.normal,
                  ),
            ),
            const SizedBox(height: 3),
            AnimatedContainer(
              duration: const Duration(milliseconds: 220),
              curve: Curves.easeOut,
              height: 2,
              width: active ? 18 : 0,
              decoration: const BoxDecoration(gradient: AppColors.goldGradient),
            ),
          ],
        ),
      ),
    );
  }
}

/// Screenshot placeholder — used until real product screenshots are added
/// to `assets/images/projects/`. Deliberately not an emoji (PRD §35
/// explicitly removes emoji project icons); this is a labeled gradient
/// frame so it's obvious it's a placeholder, not a design choice.
class ScreenshotPlaceholder extends StatelessWidget {
  final String label;
  final double aspectRatio;
  const ScreenshotPlaceholder({super.key, required this.label, this.aspectRatio = 16 / 10});

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: aspectRatio,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(AppRadii.card),
          border: Border.all(color: AppColors.cardBorder),
          gradient: LinearGradient(
            colors: [
              AppColors.surfaceElevated,
              AppColors.surface,
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Text(
              label,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppColors.offWhiteMuted.withOpacity(0.7),
                    fontStyle: FontStyle.italic,
                  ),
            ),
          ),
        ),
      ),
    );
  }
}

/// A real product screenshot — same frame language as [ScreenshotPlaceholder]
/// (rounded border, same corner radius) so a case study can mix real images
/// and not-yet-added placeholders without the gallery looking inconsistent.
class ScreenshotImage extends StatelessWidget {
  final String assetPath;
  final String label;
  final double aspectRatio;
  const ScreenshotImage({
    super.key,
    required this.assetPath,
    required this.label,
    this.aspectRatio = 4 / 3,
  });

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: aspectRatio,
      child: Container(
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(AppRadii.card),
          border: Border.all(color: AppColors.cardBorder),
        ),
        child: Semantics(
          label: label,
          image: true,
          child: Image.asset(assetPath, fit: BoxFit.cover),
        ),
      ),
    );
  }
}
