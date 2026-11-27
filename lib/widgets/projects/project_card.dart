import 'package:flutter/material.dart';
import '../../app/routes.dart';
import '../../app/theme.dart';
import '../../data/projects.dart';
import '../../utils/responsive.dart';
import '../../utils/scroll.dart';
import '../shared/common_widgets.dart';
import '../shared/tilt_card.dart';

/// A "Selected Work" card — PRD §10-13. No emoji icons (§35); the index
/// number carries the visual weight the emoji used to.
class ProjectCard extends StatefulWidget {
  final Project project;
  const ProjectCard({super.key, required this.project});

  @override
  State<ProjectCard> createState() => _ProjectCardState();
}

class _ProjectCardState extends State<ProjectCard> {
  bool _hovered = false;

  void _open(BuildContext context) {
    trackEvent('project_open', {'project': widget.project.slug});
    if (widget.project.hasCaseStudy) {
      trackEvent('case_study_open', {'project': widget.project.slug});
      Navigator.of(context).pushNamed(AppRoutes.workPath(widget.project.slug));
    }
  }

  @override
  Widget build(BuildContext context) {
    final p = widget.project;
    final r = Responsive.of(context);

    final firstShot = p.screenshots.isNotEmpty ? p.screenshots.first : null;
    final screenshot = SizedBox(
      width: r.isWide ? 320 : null,
      child: firstShot?.assetPath != null
          ? ScreenshotImage(assetPath: firstShot!.assetPath!, label: firstShot.label)
          : ScreenshotPlaceholder(label: firstShot?.label ?? '${p.title} screenshot'),
    );

    final details = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              p.index,
              style: Theme.of(context).textTheme.labelLarge?.copyWith(fontSize: 14),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(p.title, style: Theme.of(context).textTheme.headlineLarge),
            ),
          ],
        ),
        const SizedBox(height: 4),
        Text(
          p.category,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: AppColors.goldAccentLight,
              ),
        ),
        const SizedBox(height: 14),
        Text(p.cardSummary, style: Theme.of(context).textTheme.bodyLarge),
        const SizedBox(height: 16),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: p.roleTags.map(TagChip.new).toList(),
        ),
        const SizedBox(height: 12),
        Text(
          p.stack.join(' · '),
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                fontSize: 12,
                color: AppColors.offWhiteMuted.withOpacity(0.8),
              ),
        ),
        if (p.hasCaseStudy) ...[
          const SizedBox(height: 16),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'View case study',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: AppColors.goldAccent,
                      fontWeight: FontWeight.w600,
                    ),
              ),
              const SizedBox(width: 6),
              Icon(Icons.arrow_forward_rounded, size: 16, color: AppColors.goldAccent),
            ],
          ),
        ],
      ],
    );

    // NOTE: Expanded only works as a direct child of a Flex whose own size
    // is bounded. On mobile we stack vertically inside a scroll view, where
    // height is unbounded — so we switch to a plain Column there instead of
    // reusing Expanded, rather than nesting Expanded inside a vertical Flex
    // (which throws at runtime).
    final layout = r.isWide
        ? Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              screenshot,
              const SizedBox(width: 32),
              Expanded(child: details),
            ],
          )
        : Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              screenshot,
              const SizedBox(height: 20),
              details,
            ],
          );

    return TiltOnHover(
      maxTiltDegrees: 3,
      child: MouseRegion(
        onEnter: (_) => setState(() => _hovered = true),
        onExit: (_) => setState(() => _hovered = false),
        child: Semantics(
          button: true,
          label: '${p.title} — open case study',
          child: Material(
            color: Colors.transparent,
            borderRadius: BorderRadius.circular(AppRadii.card),
            child: InkWell(
              onTap: p.hasCaseStudy ? () => _open(context) : null,
              borderRadius: BorderRadius.circular(AppRadii.card),
              focusColor: AppColors.focusRing.withOpacity(0.15),
              hoverColor: AppColors.goldAccent.withOpacity(0.04),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                padding: const EdgeInsets.all(28),
                decoration: BoxDecoration(
                  color: _hovered ? AppColors.surfaceElevated : AppColors.surface,
                  borderRadius: BorderRadius.circular(AppRadii.card),
                  border: Border.all(
                    color: _hovered
                        ? AppColors.goldAccent.withOpacity(0.4)
                        : AppColors.cardBorder,
                  ),
                ),
                child: layout,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
