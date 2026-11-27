/// One "How I build" area shown in the Engineering Snapshot section.
/// This replaces the old giant skill-chip wall — PRD §16 wants a handful of
/// areas explained in a sentence, not fifty chips.
class EngineeringArea {
  final String title;
  final String description;

  const EngineeringArea({required this.title, required this.description});
}

class EngineeringSnapshotData {
  static const List<EngineeringArea> areas = [
    EngineeringArea(
      title: 'Architecture',
      description:
          'Modular Flutter applications, maintainable state management, '
          'and reusable design systems.',
    ),
    EngineeringArea(
      title: 'Product → Engineering',
      description:
          'I break down product requirements, assess feasibility, and '
          'translate them into implementation plans.',
    ),
    EngineeringArea(
      title: 'Backend',
      description:
          'Firebase Cloud Functions, Realtime Database, App Check, Remote '
          'Config, SQL, REST APIs, and serverless event-driven workflows.',
    ),
    EngineeringArea(
      title: 'Shipping',
      description:
          'App Store, Google Play, Fastlane, Bitbucket Pipelines, and '
          'GitHub Actions.',
    ),
    EngineeringArea(
      title: 'Quality & AI Tooling',
      description:
          'Patrol integration tests, AI-assisted code review, and '
          'reCAPTCHA-backed AI logic in Firebase to keep releases safe and '
          'well-tested.',
    ),
    EngineeringArea(
      title: 'Observability',
      description: 'Crashlytics, Sentry, Analytics, Mixpanel, and production debugging.',
    ),
    EngineeringArea(
      title: 'Native',
      description:
          'Kotlin platform channels, Android/iOS integrations, and release '
          'tooling.',
    ),
  ];

  /// Kept intentionally short per PRD §17 — the exhaustive list belongs on
  /// the résumé, not the homepage.
  static const Map<String, List<String>> techStack = {
    'Core': ['Flutter', 'Dart', 'BLoC', 'Provider', 'Riverpod', 'Firebase', 'REST APIs', 'Hive', 'SQLite', 'SQL'],
    'Platform': ['Android', 'iOS', 'Flutter Web', 'Kotlin', 'Swift'],
    'Infrastructure': [
      'Firebase',
      'Cloud Functions',
      'App Check',
      'Remote Config',
      'reCAPTCHA',
      'Bitbucket Pipelines',
      'GitHub Actions',
      'Fastlane',
      'Crashlytics',
      'Sentry',
      'Patrol',
    ],
  };
}
