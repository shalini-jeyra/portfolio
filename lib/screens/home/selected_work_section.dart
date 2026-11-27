import 'package:flutter/material.dart';
import '../../app/theme.dart';
import '../../data/projects.dart';
import '../../utils/responsive.dart';
import '../../widgets/projects/project_card.dart';
import '../../widgets/projects/secondary_project_card.dart';
import '../../widgets/shared/common_widgets.dart';

class SelectedWorkSection extends StatelessWidget {
  const SelectedWorkSection({super.key});

  @override
  Widget build(BuildContext context) {
    final r = Responsive.of(context);
    return Container(
      padding: EdgeInsets.symmetric(horizontal: r.pagePadding, vertical: 80),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionLabel('Selected Work'),
          const SizedBox(height: 16),
          Text('Products I\'ve built, shipped, and explored.',
              style: Theme.of(context).textTheme.displaySmall),
          const SizedBox(height: 40),
          StaggeredReveal(
            staggerMs: 120,
            children: ProjectsData.primary
                .map(
                  (p) => Padding(
                    padding: const EdgeInsets.only(bottom: 24),
                    child: ProjectCard(project: p),
                  ),
                )
                .toList(),
          ),
          const SizedBox(height: 24),
          RevealOnScroll(
            child: Text(
              'More experiments & products',
              style: Theme.of(context).textTheme.headlineLarge,
            ),
          ),
          const SizedBox(height: 20),
          RevealOnScroll(
            delayMs: 80,
            child: Wrap(
              spacing: 16,
              runSpacing: 16,
              children: ProjectsData.secondary
                  .map((p) => SecondaryProjectCard(project: p))
                  .toList(),
            ),
          ),
        ],
      ),
    );
  }
}
