class Experience {
  final String role;
  final String company;
  final String period;
  final String description;
  final List<String> highlights;
  final bool isCurrent;

  const Experience({
    required this.role,
    required this.company,
    required this.period,
    required this.description,
    required this.highlights,
    this.isCurrent = false,
  });
}

/// ── EDIT THIS DATA TO PERSONALIZE ──────────────────────────────────────────
/// Bullets prioritize ownership, architecture, shipping, technical
/// innovation, and leadership, per PRD §18 — verify dates before publishing.
class ExperienceData {
  static const List<Experience> all = [
    Experience(
      role: 'Senior Software Engineer',
      company: 'HashFame',
      period: 'Aug 2023 — Present',
      description:
          'Leading mobile development for a creator-centric influencer '
          'marketing platform with 70k+ verified creators.',
      highlights: [
        'Own architecture and mobile development from initial launch through ongoing lifecycle',
        'Migrated to a scalable Bloc-based state management system',
        'Designed a modular server-driven UI system for backend-controlled notifications',
        'Built and maintain CI/CD pipelines that cut manual App Store submission time by 40%',
        'Mentor engineers and help shape Agile workflows on the team',
      ],
      isCurrent: true,
    ),
    Experience(
      role: 'Software Developer',
      company: 'Avow Solutions Inc',
      period: 'Dec 2021 — Apr 2023',
      description:
          'Developed and owned the initial launch of production Flutter '
          'applications for CargoEZ, an enterprise logistics CRM.',
      highlights: [
        'Owned the initial launch of CargoEZ and its companion portal app',
        'Optimized Flutter UI rendering for complex logistics dashboards',
        'Secured REST API integrations across multiple backend services',
        'Streamlined production deployments and the Android build lifecycle',
      ],
    ),
    Experience(
      role: 'Software Engineer — Mobile',
      company: 'CoreIllustrio',
      period: 'Nov 2020 — Nov 2021',
      description:
          'Delivered cross-platform mobile solutions for food tech and '
          'construction verticals, working directly with clients on product '
          'direction.',
      highlights: [
        'Built Nutrimate, a calorie-based food delivery app for vendors and customers',
        'Developed Supply Space, an offline-first B2B marketplace for construction materials',
        'Collaborated directly with clients on product and feature direction',
      ],
    ),
  ];
}
