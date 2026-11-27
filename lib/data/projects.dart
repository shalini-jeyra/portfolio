/// A concrete engineering contribution shown as a card inside a case study
/// (PRD §10, "Selected engineering work"). `impact` is optional and should
/// only be set when there's a real, defensible number behind it — PRD §32.
class EngineeringHighlight {
  final String title;
  final String description;
  final String? impact;

  const EngineeringHighlight({
    required this.title,
    required this.description,
    this.impact,
  });
}

/// One step in a founder-story narrative
/// (Observation → Problem → Idea → Brand → Website → Launch).
class StoryStep {
  final String label;
  final String description;
  const StoryStep({required this.label, required this.description});
}

/// One entry in a case study's "Screenshots" section. `assetPath` is null
/// until a real image is added, in which case the gallery falls back to a
/// labeled placeholder frame instead of showing nothing.
class ProjectScreenshot {
  final String label;
  final String? assetPath;
  const ProjectScreenshot({required this.label, this.assetPath});
}

enum ProjectTier { flagship, secondary, experiment }

class Project {
  final String slug; // used for /work/:slug routing
  final String index; // "01", "02", ...
  final String title;
  final String category; // "Creator economy · Influencer platform"
  final String cardSummary; // 1-2 line description on the card
  final List<String> roleTags; // ["Senior Software Engineer"] or ["Founder","Product",...]
  final List<String> stack;
  final String? liveUrl;
  final String? githubUrl;
  final ProjectTier tier;
  final bool aiAssisted;

  // Case-study-only fields (null/empty when the project has no dedicated page).
  final bool hasCaseStudy;
  final String? heroDescription;
  final String? platform;
  final String? caseStudyStack;
  final String? status;
  final String? myRole; // narrative paragraph, not a tech list — PRD §10
  final List<EngineeringHighlight> engineeringHighlights;
  final List<StoryStep> storySteps;
  final String? outcome;
  final List<ProjectScreenshot> screenshots;

  const Project({
    required this.slug,
    required this.index,
    required this.title,
    required this.category,
    required this.cardSummary,
    required this.roleTags,
    required this.stack,
    this.liveUrl,
    this.githubUrl,
    required this.tier,
    this.aiAssisted = false,
    this.hasCaseStudy = false,
    this.heroDescription,
    this.platform,
    this.caseStudyStack,
    this.status,
    this.myRole,
    this.engineeringHighlights = const [],
    this.storySteps = const [],
    this.outcome,
    this.screenshots = const [],
  });
}

/// ── EDIT THIS DATA TO PERSONALIZE ──────────────────────────────────────────
/// Content follows the priority matrix in PRD §34: HashFame and CargoEZ
/// are flagship projects, with secondary projects following.
class ProjectsData {
  // Primary — shown in "Selected Work" on the homepage, each with a case study.
  static const List<Project> primary = [
    Project(
      slug: 'hashfame',
      index: '01',
      title: 'HashFame',
      category: 'Creator economy · Influencer platform',
      cardSummary:
          'Production mobile platform connecting brands and creators.',
      roleTags: ['Senior Software Engineer'],
      stack: ['Flutter', 'Dart', 'BLoC', 'Firebase'],
      liveUrl: 'https://apps.apple.com/in/app/hashfame/id6452017249',
      tier: ProjectTier.flagship,
      hasCaseStudy: true,
      heroDescription:
          'A production creator/influencer platform built for discovering, '
          'managing, and running creator campaigns for brands and 70,000+ '
          'verified creators.',
      platform: 'iOS · Android',
      caseStudyStack: 'Flutter · Dart · Firebase · Node.js',
      status: 'Production',
      myRole:
          'I own mobile architecture and development at HashFame, from '
          'initial launch through the app\'s ongoing lifecycle. That '
          'includes migrating the app to a scalable Bloc-based state '
          'management system, shipping production releases, running '
          'CI/CD, refactoring the design system, and mentoring other '
          'engineers on the team.',
      engineeringHighlights: [
        EngineeringHighlight(
          title: 'CI/CD & Release Automation',
          description:
              'Bitbucket Pipelines + Fastlane, with an automated AI PR '
              'review step in the merge flow.',
          impact: 'Cut manual App Store submission time by 40%',
        ),
        EngineeringHighlight(
          title: 'Server-Driven UI',
          description:
              'Designed a modular SDUI notification system that renders '
              'interactive components from backend JSON schemas — no '
              'app-store release required to change them.',
        ),
        EngineeringHighlight(
          title: 'Firebase Architecture',
          description:
              'Built Cloud Functions triggered by Realtime Database writes '
              'to handle campaign-state transitions, validation, and '
              'feedback flows.',
        ),
        EngineeringHighlight(
          title: 'Performance',
          description:
              'Optimized rendering, frame rates, and memory usage, '
              'including CustomPainter work and RenderFlex fixes.',
        ),
        EngineeringHighlight(
          title: 'Native Android',
          description:
              'Implemented Kotlin platform-channel handling for Google Play '
              'Install Referrer edge cases.',
        ),
      ],
      outcome:
          'HashFame remains in active production, serving brands and '
          'creators across iOS and Android with a codebase I continue to '
          'own and evolve.',
      screenshots: [
        ProjectScreenshot(
          label: 'Home feed / campaign discovery',
          assetPath: 'assets/images/projects/hashfame-feed.jpg',
        ),
        ProjectScreenshot(
          label: 'Campaign detail & application flow',
          assetPath: 'assets/images/projects/hashfame-inbox.jpg',
        ),
        ProjectScreenshot(
          label: 'Creator profile',
          assetPath: 'assets/images/projects/hashfame-profile.jpg',
        ),
      ],
    ),
    Project(
      slug: 'cargoez',
      index: '02',
      title: 'CargoEZ',
      category: 'Logistics · CRM · Cross-platform',
      cardSummary: 'Production logistics and network CRM application.',
      roleTags: ['Software Developer'],
      stack: ['Flutter', 'REST APIs', 'Responsive UI'],
      liveUrl: 'https://apps.apple.com/us/app/cargoez/id1629677253',
      tier: ProjectTier.flagship,
      hasCaseStudy: true,
      heroDescription:
          'An enterprise CRM logistics application, shipped to the App '
          'Store and Google Play, used for managing freight and network '
          'operations.',
      platform: 'iOS · Android',
      caseStudyStack: 'Flutter · REST APIs',
      status: 'Production',
      myRole:
          'I developed and owned the initial launch of CargoEZ and its '
          'companion portal app, optimizing complex dashboard UI and '
          'securing REST API integrations across services.',
      engineeringHighlights: [
        EngineeringHighlight(
          title: 'Dashboard Rendering',
          description:
              'Optimized Flutter UI rendering for complex logistics '
              'dashboards handling dense, real-time data.',
        ),
        EngineeringHighlight(
          title: 'API Integration',
          description:
              'Secured REST API integrations across multiple backend '
              'services powering shipment tracking and CRM data.',
        ),
        EngineeringHighlight(
          title: 'Release Pipeline',
          description:
              'Streamlined production deployments and the Android build '
              'lifecycle for consistent releases.',
        ),
      ],
      outcome:
          'Shipped to production on both platforms, including a companion '
          'field-operations app (CargoEZ Portal).',
      screenshots: [
        ProjectScreenshot(
          label: 'Dashboard',
          assetPath: 'assets/images/projects/cargoez-dashboard.jpg',
        ),
        ProjectScreenshot(
          label: 'Shipment detail',
          assetPath: 'assets/images/projects/cargoez-leads.jpg',
        ),
      ],
    ),
  ];

  // Secondary — compact cards only, no dedicated case study page (PRD §14).
  static const List<Project> secondary = [
    Project(
      slug: 'cargoez-portal',
      index: '03',
      title: 'CargoEZ Portal',
      category: 'Logistics · Field operations',
      cardSummary:
          'Companion field-operations app for CargoEZ, built for '
          'on-the-ground shipment and network management.',
      roleTags: ['Software Developer'],
      stack: ['Flutter', 'REST APIs'],
      tier: ProjectTier.secondary,
    ),
    Project(
      slug: 'nutrimate',
      index: '04',
      title: 'Nutrimate',
      category: 'Food tech · Marketplace',
      cardSummary:
          'Calorie-based food delivery app with custom reactive UI for '
          'vendors and customers.',
      roleTags: ['Software Engineer (Mobile)'],
      stack: ['Flutter', 'Reactive UI'],
      tier: ProjectTier.secondary,
    ),
    Project(
      slug: 'supply-space',
      index: '05',
      title: 'Supply Space',
      category: 'B2B commerce · Construction',
      cardSummary:
          'Mobile marketplace for construction materials and hardware '
          'tools, with offline-first support.',
      roleTags: ['Software Engineer (Mobile)'],
      stack: ['Flutter', 'Offline-first'],
      tier: ProjectTier.secondary,
    ),
  ];

  static List<Project> get all => [...primary, ...secondary];

  static Project? bySlug(String slug) {
    for (final project in all) {
      if (project.slug == slug) return project;
    }
    return null;
  }
}
