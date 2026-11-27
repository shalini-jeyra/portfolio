class PersonalInfo {
  final String name;
  final String title;
  final String heroHeadline;
  final String heroSupportingCopy;
  final String location;
  final String email;
  final String github;
  final String linkedin;
  final String yearsOfExperience;

  /// Served straight out of `web/`, so it ships with the site rather than
  /// depending on a Drive/Notion link that can rot or gate behind sign-in.
  /// Root-relative on purpose: with `usePathUrlStrategy` a bare relative
  /// path would resolve against `/work/<slug>` on case-study pages and 404.
  /// Referenced from the navbar, hero, contact card and footer (PRD §22).
  final String resumeUrl;

  const PersonalInfo({
    required this.name,
    required this.title,
    required this.heroHeadline,
    required this.heroSupportingCopy,
    required this.location,
    required this.email,
    required this.github,
    required this.linkedin,
    required this.yearsOfExperience,
    required this.resumeUrl,
  });
}

/// Credibility strip stat — PRD §8. Every value here must be true,
/// defensible, and specific; no vanity metrics (PRD §32).
class CredibilityStat {
  final String value;
  final String label;
  const CredibilityStat({required this.value, required this.label});
}

/// "Currently" personality module — PRD §20. Only include things that are
/// genuinely fine to be public.
class CurrentlyItem {
  final String verb; // "Building", "Working with", "Exploring", "Making"
  final String value;
  final String? url;
  const CurrentlyItem({required this.verb, required this.value, this.url});
}

class PersonalData {
  static const PersonalInfo info = PersonalInfo(
    name: 'Ashlin Shalini',
    title: 'Senior Software Engineer',
    heroHeadline: 'I build and ship\nproduction-grade products.',
    heroSupportingCopy:
        'Senior Software Engineer with 5+ years of experience building '
        'mobile and cross-platform applications with Flutter — from '
        'architecture and implementation to production releases.',
    location: 'Bengaluru, India',
    email: 'ashlinshalini@gmail.com',
    github: 'https://github.com/shalini-jeyra',
    linkedin: 'https://www.linkedin.com/in/ashlinshalini',
    yearsOfExperience: '5+',
    resumeUrl: '/Ashlin_Shalini_Resume.pdf',
  );

  static const List<CredibilityStat> credibilityStrip = [
    CredibilityStat(value: '5+ Years', label: 'Software Engineering'),
    CredibilityStat(value: 'Production Apps', label: 'iOS + Android'),
    CredibilityStat(value: 'Senior', label: 'Software Engineer'),
    CredibilityStat(value: 'Idea → Launch', label: 'Personal + Professional'),
  ];

  static const List<CurrentlyItem> currently = [
    CurrentlyItem(verb: 'Building', value: 'Scalable Flutter & mobile apps'),
    CurrentlyItem(verb: 'Working with', value: 'Flutter + AI-assisted tooling'),
    CurrentlyItem(verb: 'Exploring', value: 'Product design & system architecture'),
    CurrentlyItem(verb: 'Making', value: 'Crochet / creative projects'),
  ];

  /// "Beyond the code" intro — PRD §19. Kept short and personal on purpose;
  /// this is not a second résumé paragraph.
  static const String aboutIntro =
      'Outside of shipping code, I spend a lot of time thinking about how '
      'great products and user experiences come together. When I\'m not '
      'building things, I\'m usually traveling, tinkering with a new tool, '
      'or working on a crochet project.';
}
