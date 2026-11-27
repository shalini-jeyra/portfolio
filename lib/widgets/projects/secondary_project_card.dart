import 'package:flutter/material.dart';
import '../../app/routes.dart';
import '../../app/theme.dart';
import '../../data/projects.dart';
import '../../utils/scroll.dart';
import '../shared/common_widgets.dart';
import '../shared/tilt_card.dart';

/// Compact card for "More experiments & products" — PRD §14.
class SecondaryProjectCard extends StatefulWidget {
  final Project project;
  const SecondaryProjectCard({super.key, required this.project});

  @override
  State<SecondaryProjectCard> createState() => _SecondaryProjectCardState();
}

class _SecondaryProjectCardState extends State<SecondaryProjectCard> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final p = widget.project;
    return TiltOnHover(
      maxTiltDegrees: 5,
      child: MouseRegion(
        onEnter: (_) => setState(() => _hovered = true),
        onExit: (_) => setState(() => _hovered = false),
        child: Semantics(
          button: p.hasCaseStudy,
          label: p.title,
          child: Material(
            color: Colors.transparent,
            borderRadius: BorderRadius.circular(AppRadii.card),
            child: InkWell(
              borderRadius: BorderRadius.circular(AppRadii.card),
              onTap: p.hasCaseStudy
                  ? () {
                      trackEvent('project_open', {'project': p.slug});
                      Navigator.of(context).pushNamed(AppRoutes.workPath(p.slug));
                    }
                  : null,
              child: Container(
                width: 260,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: _hovered ? AppColors.surfaceElevated : AppColors.surface,
                  borderRadius: BorderRadius.circular(AppRadii.card),
                  border: Border.all(
                    color: _hovered
                        ? AppColors.goldAccent.withOpacity(0.35)
                        : AppColors.cardBorder,
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (p.aiAssisted)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: TagChip(
                          'EXPERIMENT · AI-ASSISTED',
                          color: AppColors.statusExperiment,
                        ),
                      ),
                    Text(p.title, style: Theme.of(context).textTheme.headlineMedium),
                    const SizedBox(height: 4),
                    Text(
                      p.category,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: AppColors.goldAccentLight,
                            fontSize: 12,
                          ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      p.cardSummary,
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    if (p.stack.isNotEmpty) ...[
                      const SizedBox(height: 10),
                      Text(
                        p.stack.join(' · '),
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              fontSize: 11,
                              color: AppColors.offWhiteMuted.withOpacity(0.7),
                            ),
                      ),
                    ],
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
