import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../app/theme.dart';
import '../../data/projects.dart';
import '../../utils/launch.dart';
import '../../utils/responsive.dart';
import '../../utils/scroll.dart';
import '../../widgets/shared/common_widgets.dart';
import '../../widgets/shared/footer.dart';
import '../../widgets/shared/grain_overlay.dart';
import '../../widgets/shared/tilt_card.dart';

/// Case study page — PRD §37 `/work/:project`:
/// hero → role → (engineering work | founder story) → screenshots →
/// outcome → stack → links.
class CaseStudyScreen extends StatelessWidget {
  final Project project;
  const CaseStudyScreen({super.key, required this.project});

  @override
  Widget build(BuildContext context) {
    final r = Responsive.of(context);
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        leading: Semantics(
          button: true,
          label: 'Back to home',
          child: IconButton(
            icon: const Icon(Icons.arrow_back_rounded),
            onPressed: () => Navigator.of(context).pop(),
          ),
        ),
        title: Text(project.title, style: Theme.of(context).textTheme.headlineMedium),
      ),
      body: Stack(
        children: [
          const Positioned.fill(child: GrainOverlay()),
          SingleChildScrollView(
            child: Column(
              children: [
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: r.pagePadding, vertical: 48),
                  child: ConstrainedBox(
                    constraints: BoxConstraints(maxWidth: r.maxContentWidth),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (project.aiAssisted) ...[
                          TagChip(
                            'EXPERIMENT · AI-ASSISTED DEVELOPMENT',
                            color: AppColors.statusExperiment,
                          ),
                          const SizedBox(height: 16),
                        ],
                        Text(project.title, style: Theme.of(context).textTheme.displayMedium)
                            .animate()
                            .fadeIn(duration: const Duration(milliseconds: 400))
                            .slideY(begin: 0.15, end: 0, curve: Curves.easeOutCubic),
                        const SizedBox(height: 16),
                        if (project.heroDescription != null)
                          ConstrainedBox(
                            constraints: const BoxConstraints(maxWidth: 640),
                            child: Text(
                              project.heroDescription!,
                              style:
                                  Theme.of(context).textTheme.bodyLarge?.copyWith(fontSize: 17),
                            ),
                          ),
                        const SizedBox(height: 32),
                        _MetaRow(project: project),
                        const SizedBox(height: 48),
                        if (project.myRole != null)
                          ..._section(context, 'My role', [
                            Text(project.myRole!, style: Theme.of(context).textTheme.bodyLarge),
                          ]),
                        if (project.engineeringHighlights.isNotEmpty)
                          ..._section(context, 'Selected engineering work', [
                            _HighlightGrid(highlights: project.engineeringHighlights),
                          ]),
                        if (project.storySteps.isNotEmpty)
                          ..._section(context, 'Why I built it', [
                            _StoryFlow(steps: project.storySteps),
                          ]),
                        // Guard on *renderable* screenshots, not just declared
                        // ones — otherwise a project whose images aren't in
                        // yet gets a "Screenshots" heading over empty space.
                        if (project.screenshots.any((s) => s.assetPath != null))
                          ..._section(context, 'Screenshots', [
                            _ScreenshotGallery(screenshots: project.screenshots),
                          ]),
                        if (project.outcome != null)
                          ..._section(context, 'Outcome', [
                            Text(project.outcome!, style: Theme.of(context).textTheme.bodyLarge),
                          ]),
                        ..._section(context, 'Stack', [
                          Wrap(
                            spacing: 8,
                            runSpacing: 8,
                            children: project.stack.map(TagChip.new).toList(),
                          ),
                        ]),
                        if (project.liveUrl != null || project.githubUrl != null)
                          ..._section(context, 'Links', [
                            Wrap(
                              spacing: 12,
                              runSpacing: 12,
                              children: [
                                if (project.liveUrl != null)
                                  PrimaryButton(
                                    label: 'View live ↗',
                                    onTap: () => _open(project.liveUrl!, 'view_live'),
                                  ),
                                if (project.githubUrl != null)
                                  GhostButton(
                                    label: 'GitHub ↗',
                                    onTap: () =>
                                        _open(project.githubUrl!, 'github_click'),
                                  ),
                              ],
                            ),
                          ]),
                        const SizedBox(height: 8),
                      ],
                    ),
                  ),
                ),
                const PortfolioFooter(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _open(String url, String event) async {
    trackEvent(event, {'project': project.slug});
    await openExternalUrl(url);
  }

  List<Widget> _section(BuildContext context, String title, List<Widget> children) {
    return [
      RevealOnScroll(child: Text(title, style: Theme.of(context).textTheme.headlineLarge)),
      const SizedBox(height: 16),
      RevealOnScroll(delayMs: 60, child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: children)),
      const SizedBox(height: 40),
    ];
  }
}

class _MetaRow extends StatelessWidget {
  final Project project;
  const _MetaRow({required this.project});

  @override
  Widget build(BuildContext context) {
    final items = <MapEntry<String, String>>[
      if (project.roleTags.isNotEmpty) MapEntry('Role', project.roleTags.join(' · ')),
      if (project.platform != null) MapEntry('Platform', project.platform!),
      if (project.caseStudyStack != null) MapEntry('Stack', project.caseStudyStack!),
      if (project.status != null) MapEntry('Status', project.status!),
    ];
    return Wrap(
      spacing: 40,
      runSpacing: 20,
      children: items
          .map(
            (e) => SizedBox(
              width: 160,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(e.key.toUpperCase(),
                      style: Theme.of(context).textTheme.labelLarge?.copyWith(fontSize: 11)),
                  const SizedBox(height: 4),
                  Text(e.value,
                      style: Theme.of(context)
                          .textTheme
                          .bodyLarge
                          ?.copyWith(color: AppColors.offWhite)),
                ],
              ),
            ),
          )
          .toList(),
    );
  }
}

class _HighlightGrid extends StatelessWidget {
  final List<EngineeringHighlight> highlights;
  const _HighlightGrid({required this.highlights});

  @override
  Widget build(BuildContext context) {
    final r = Responsive.of(context);
    final columns = r.isWide ? 2 : 1;
    return LayoutBuilder(
      builder: (context, constraints) {
        final gap = 16.0;
        final width = (constraints.maxWidth - gap * (columns - 1)) / columns;
        return Wrap(
          spacing: gap,
          runSpacing: gap,
          children: highlights
              .map(
                (h) => SizedBox(
                  width: width,
                  child: TiltOnHover(
                    maxTiltDegrees: 4,
                    child: Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: AppColors.surface,
                        borderRadius: BorderRadius.circular(AppRadii.card),
                        border: Border.all(color: AppColors.cardBorder),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(h.title, style: Theme.of(context).textTheme.headlineMedium),
                          const SizedBox(height: 8),
                          Text(h.description, style: Theme.of(context).textTheme.bodyMedium),
                          if (h.impact != null) ...[
                            const SizedBox(height: 10),
                            TagChip(h.impact!),
                          ],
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

class _StoryFlow extends StatelessWidget {
  final List<StoryStep> steps;
  const _StoryFlow({required this.steps});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: steps.asMap().entries.map((entry) {
        final isLast = entry.key == steps.length - 1;
        final step = entry.value;
        return Padding(
          padding: const EdgeInsets.only(bottom: 4),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                children: [
                  Container(
                    width: 10,
                    height: 10,
                    decoration: const BoxDecoration(
                      color: AppColors.statusPersonal,
                      shape: BoxShape.circle,
                    ),
                  ),
                  if (!isLast)
                    Container(width: 2, height: 48, color: AppColors.divider),
                ],
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.only(bottom: 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        step.label,
                        style: Theme.of(context).textTheme.labelLarge?.copyWith(fontSize: 13),
                      ),
                      const SizedBox(height: 4),
                      Text(step.description, style: Theme.of(context).textTheme.bodyLarge),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }
}

class _ScreenshotGallery extends StatelessWidget {
  final List<ProjectScreenshot> screenshots;
  const _ScreenshotGallery({required this.screenshots});

  @override
  Widget build(BuildContext context) {
    // Only render entries that actually have an image. An empty labelled
    // frame in a public case study reads as a broken image, and it draws the
    // eye straight to the thing that's missing — better to show two real
    // screenshots than three where one is a hole.
    final withImages = screenshots.where((s) => s.assetPath != null).toList();

    return Wrap(
      spacing: 16,
      runSpacing: 16,
      children: withImages
          .map(
            (s) => SizedBox(
              width: 320,
              child: TiltOnHover(
                maxTiltDegrees: 4,
                child: ScreenshotImage(
                  assetPath: s.assetPath!,
                  label: s.label,
                  aspectRatio: 4 / 3,
                ),
              ),
            ),
          )
          .toList(),
    );
  }
}
