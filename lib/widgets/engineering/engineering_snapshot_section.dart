import 'package:flutter/material.dart';
import '../../app/theme.dart';
import '../../data/engineering_snapshot.dart';
import '../../utils/responsive.dart';
import '../shared/common_widgets.dart';
import '../shared/tilt_card.dart';

/// PRD §16 — replaces the old giant skill-chip wall. Each area gets one
/// sentence of "how I build", not a taxonomy of every library ever touched.
class EngineeringSnapshotSection extends StatelessWidget {
  const EngineeringSnapshotSection({super.key});

  @override
  Widget build(BuildContext context) {
    final r = Responsive.of(context);
    final columns = r.isLargeDesktop ? 3 : (r.isWide ? 2 : 1);

    return Container(
      padding: EdgeInsets.symmetric(horizontal: r.pagePadding, vertical: 80),
      color: AppColors.surface.withOpacity(0.35),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionLabel('Engineering'),
          const SizedBox(height: 16),
          Text('How I build', style: Theme.of(context).textTheme.displaySmall),
          const SizedBox(height: 32),
          RevealOnScroll(child: _AreaGrid(columns: columns)),
          const SizedBox(height: 48),
          Text('Tech stack', style: Theme.of(context).textTheme.headlineLarge),
          const SizedBox(height: 20),
          ...EngineeringSnapshotData.techStack.entries.map(
            (entry) => Padding(
              padding: const EdgeInsets.only(bottom: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    entry.key,
                    style: Theme.of(context).textTheme.labelLarge,
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: entry.value.map(TagChip.new).toList(),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _AreaGrid extends StatelessWidget {
  final int columns;
  const _AreaGrid({required this.columns});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final gap = 20.0;
        final width = (constraints.maxWidth - gap * (columns - 1)) / columns;
        return Wrap(
          spacing: gap,
          runSpacing: gap,
          children: EngineeringSnapshotData.areas
              .map(
                (area) => SizedBox(
                  width: width,
                  child: TiltOnHover(
                    maxTiltDegrees: 5,
                    child: Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: AppColors.background,
                        borderRadius: BorderRadius.circular(AppRadii.card),
                        border: Border.all(color: AppColors.cardBorder),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            area.title,
                            style: Theme.of(context).textTheme.headlineMedium,
                          ),
                          const SizedBox(height: 8),
                          Text(
                            area.description,
                            style: Theme.of(context).textTheme.bodyMedium,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              )
              .toList(),
        );
      },
    );
  }
}
