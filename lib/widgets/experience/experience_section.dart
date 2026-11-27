import 'package:flutter/material.dart';
import '../../app/theme.dart';
import '../../data/experience.dart';
import '../../utils/responsive.dart';
import '../shared/common_widgets.dart';

class ExperienceSection extends StatelessWidget {
  const ExperienceSection({super.key});

  @override
  Widget build(BuildContext context) {
    final r = Responsive.of(context);
    return Container(
      padding: EdgeInsets.symmetric(horizontal: r.pagePadding, vertical: 80),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionLabel('Experience'),
          const SizedBox(height: 16),
          Text('Where I\'ve worked', style: Theme.of(context).textTheme.displaySmall),
          const SizedBox(height: 40),
          StaggeredReveal(
            staggerMs: 100,
            children: ExperienceData.all
                .map(
                  (e) => Padding(
                    padding: const EdgeInsets.only(bottom: 36),
                    child: _ExperienceEntry(experience: e),
                  ),
                )
                .toList(),
          ),
        ],
      ),
    );
  }
}

class _ExperienceEntry extends StatelessWidget {
  final Experience experience;
  const _ExperienceEntry({required this.experience});

  @override
  Widget build(BuildContext context) {
    final r = Responsive.of(context);

    final meta = SizedBox(
      width: r.isWide ? 220 : null,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Flexible(
                child: Text(experience.role, style: Theme.of(context).textTheme.headlineMedium),
              ),
              if (experience.isCurrent) ...[
                const SizedBox(width: 8),
                Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: Container(
                    width: 8,
                    height: 8,
                    decoration: const BoxDecoration(
                      color: Color(0xFF4ADE80),
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
              ],
            ],
          ),
          const SizedBox(height: 4),
          Text(
            experience.company,
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: AppColors.goldAccentLight,
                ),
          ),
          const SizedBox(height: 4),
          Text(experience.period, style: Theme.of(context).textTheme.bodyMedium),
        ],
      ),
    );

    final body = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(experience.description, style: Theme.of(context).textTheme.bodyLarge),
        const SizedBox(height: 12),
        ...experience.highlights.map(
          (h) => Padding(
            padding: const EdgeInsets.only(bottom: 6),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 7),
                  child: Container(
                    width: 5,
                    height: 5,
                    decoration: const BoxDecoration(
                      color: AppColors.goldAccent,
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(h, style: Theme.of(context).textTheme.bodyMedium),
                ),
              ],
            ),
          ),
        ),
      ],
    );

    // Same rule as ProjectCard: Expanded only as a direct child of a
    // bounded-height Flex, so mobile gets a plain Column instead of a
    // vertical Flex with an Expanded child.
    final layout = r.isWide
        ? Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [meta, const SizedBox(width: 24), Expanded(child: body)],
          )
        : Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [meta, const SizedBox(height: 16), body],
          );

    return Container(
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppRadii.card),
        border: Border.all(color: AppColors.cardBorder),
      ),
      child: layout,
    );
  }
}
