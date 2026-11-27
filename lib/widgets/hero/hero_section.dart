import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../app/theme.dart';
import '../../data/personal_info.dart';
import '../../utils/launch.dart';
import '../../utils/responsive.dart';
import '../../utils/scroll.dart';
import '../shared/common_widgets.dart';
import '../shared/cursor_spotlight.dart';

/// PRD §7 — answers "who are you and what do you do?" in one screen.
/// Deliberately no generic developer illustration; the visual slot below
/// the CTAs is meant for real product screenshots once available.
///
/// Entrance is a staggered reveal (eyebrow → title → headline → copy →
/// tags → CTAs), each offset slightly later than the last, rather than
/// everything fading in as one block — this is what makes a hero feel
/// directed instead of just "the page loaded."
class HeroSection extends StatelessWidget {
  final VoidCallback onViewWorkTap;

  const HeroSection({super.key, required this.onViewWorkTap});

  Future<void> _openResume() async {
    trackEvent('resume_click', {'source': 'hero'});
    await openExternalUrl(PersonalData.info.resumeUrl);
  }

  @override
  Widget build(BuildContext context) {
    final r = Responsive.of(context);
    final info = PersonalData.info;
    final reduceMotion = MediaQuery.of(context).disableAnimations;

    Widget stagger(Widget child, int index) {
      if (reduceMotion) return child;
      return child
          .animate()
          .fadeIn(
            delay: Duration(milliseconds: 80 * index),
            duration: const Duration(milliseconds: 500),
          )
          .slideY(
            begin: 0.25,
            end: 0,
            delay: Duration(milliseconds: 80 * index),
            duration: const Duration(milliseconds: 500),
            curve: Curves.easeOutCubic,
          );
    }

    return CursorSpotlight(
      child: Container(
        constraints: const BoxConstraints(minHeight: 560),
        padding: EdgeInsets.symmetric(
          horizontal: r.pagePadding,
          vertical: r.isWide ? 96 : 56,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            stagger(
              Text(
                info.name.toUpperCase(),
                style: Theme.of(context).textTheme.labelLarge?.copyWith(
                      fontSize: 14,
                      letterSpacing: 3,
                    ),
              ),
              0,
            ),
            const SizedBox(height: 8),
            stagger(
              Text(info.title, style: Theme.of(context).textTheme.headlineMedium),
              1,
            ),
            const SizedBox(height: 28),
            stagger(
              Text(
                info.heroHeadline,
                style: (r.isWide
                        ? Theme.of(context).textTheme.displayLarge
                        : Theme.of(context).textTheme.displayMedium)
                    ?.copyWith(color: AppColors.offWhite),
              ),
              2,
            ),
            const SizedBox(height: 24),
            stagger(
              ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 620),
                child: Text(
                  info.heroSupportingCopy,
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(fontSize: 17),
                ),
              ),
              3,
            ),
            const SizedBox(height: 12),
            stagger(
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  TagChip('${info.yearsOfExperience} Years'),
                  const TagChip('Flutter'),
                  const TagChip('Dart'),
                  const TagChip('Mobile'),
                  const TagChip('Web'),
                ],
              ),
              4,
            ),
            const SizedBox(height: 40),
            stagger(
              Wrap(
                spacing: 16,
                runSpacing: 12,
                children: [
                  PrimaryButton(
                    label: 'View my work',
                    icon: Icons.arrow_downward_rounded,
                    onTap: () {
                      trackEvent('project_open', {'source': 'hero_cta'});
                      onViewWorkTap();
                    },
                  ),
                  GhostButton(
                    label: 'Resume ↗',
                    onTap: _openResume,
                  ),
                ],
              ),
              5,
            ),
          ],
        ),
      ),
    );
  }
}
