import 'package:flutter/material.dart';
import '../../app/theme.dart';
import '../../data/personal_info.dart';
import '../../utils/launch.dart';
import '../../utils/responsive.dart';
import '../../widgets/shared/common_widgets.dart';
import '../../widgets/shared/tilt_card.dart';

/// PRD §19-20 — "Beyond the code" plus the small "Currently" personality
/// module. This is what keeps the portfolio from reading as a template.
class AboutSection extends StatelessWidget {
  const AboutSection({super.key});

  Future<void> _launchUrl(String url) async {
    await openExternalUrl(url);
  }

  @override
  Widget build(BuildContext context) {
    final r = Responsive.of(context);
    return Container(
      padding: EdgeInsets.symmetric(horizontal: r.pagePadding, vertical: 80),
      color: AppColors.surface.withOpacity(0.35),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionLabel('About'),
          const SizedBox(height: 16),
          Text('Beyond the code', style: Theme.of(context).textTheme.displaySmall),
          const SizedBox(height: 24),
          RevealOnScroll(
            child: r.isWide
                ? Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _ProfilePhoto(),
                      const SizedBox(width: 32),
                      Expanded(child: _AboutIntroText()),
                    ],
                  )
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _ProfilePhoto(),
                      const SizedBox(height: 20),
                      _AboutIntroText(),
                    ],
                  ),
          ),
          const SizedBox(height: 40),
          Text('Currently', style: Theme.of(context).textTheme.headlineLarge),
          const SizedBox(height: 16),
          RevealOnScroll(
            delayMs: 100,
            child: Wrap(
              spacing: 16,
              runSpacing: 16,
              children: PersonalData.currently
                  .map(
                    (item) => TiltOnHover(
                      maxTiltDegrees: 5,
                      child: MouseRegion(
                        cursor: item.url != null
                            ? SystemMouseCursors.click
                            : SystemMouseCursors.basic,
                        child: GestureDetector(
                          onTap: item.url != null ? () => _launchUrl(item.url!) : null,
                          child: Container(
                            width: 240,
                            height: 132,
                            padding: const EdgeInsets.all(18),
                            decoration: BoxDecoration(
                              color: AppColors.background,
                              borderRadius: BorderRadius.circular(AppRadii.card),
                              border: Border.all(
                                color: AppColors.statusPersonal.withOpacity(0.25),
                              ),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  item.verb.toUpperCase(),
                                  style: Theme.of(context).textTheme.labelLarge?.copyWith(
                                        fontSize: 11,
                                        color: AppColors.statusPersonal,
                                      ),
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  item.value,
                                  style: Theme.of(context).textTheme.bodyLarge,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  )
                  .toList(),
            ),
          ),
        ],
      ),
    );
  }
}

class _ProfilePhoto extends StatelessWidget {
  const _ProfilePhoto();

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: 'Photo of ${PersonalData.info.name}',
      image: true,
      child: Container(
        width: 96,
        height: 96,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: AppColors.statusPersonal.withOpacity(0.4), width: 2),
          image: const DecorationImage(
            image: AssetImage('assets/images/profile.jpeg'),
            fit: BoxFit.cover,
          ),
        ),
      ),
    );
  }
}

class _AboutIntroText extends StatelessWidget {
  const _AboutIntroText();

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 640),
      child: Text(
        PersonalData.aboutIntro,
        style: Theme.of(context).textTheme.bodyLarge?.copyWith(fontSize: 17),
      ),
    );
  }
}
