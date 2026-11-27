import 'package:flutter/material.dart';
import '../data/projects.dart';
import '../screens/home/home_screen.dart';
import '../screens/case_study/case_study_screen.dart';

/// PRD §37 asks for real page types instead of one giant scrolling page:
/// `/` for the homepage and `/work/:slug` for each case study. This keeps
/// URLs shareable (e.g. linking a recruiter straight to /work/hashfame).
class AppRoutes {
  static const home = '/';
  static const workPrefix = '/work/';

  static String workPath(String slug) => '$workPrefix$slug';

  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    final uri = Uri.parse(settings.name ?? home);

    if (uri.path == home || uri.path.isEmpty) {
      return _page(const HomeScreen(), settings);
    }

    if (uri.path.startsWith(workPrefix)) {
      final slug = uri.path.substring(workPrefix.length);
      final project = ProjectsData.bySlug(slug);
      if (project != null) {
        return _page(CaseStudyScreen(project: project), settings);
      }
    }

    // Unknown route — fall back to home rather than a dead end.
    return _page(const HomeScreen(), settings);
  }

  static Route<dynamic> _page(Widget child, RouteSettings settings) {
    // A fade + gentle scale-up reads as "opening a document", closer to the
    // feel of a case study, rather than Flutter's default platform slide
    // transition (which also looks like an Android back-stack push, an odd
    // fit for a portfolio).
    return PageRouteBuilder(
      settings: settings,
      transitionDuration: const Duration(milliseconds: 320),
      reverseTransitionDuration: const Duration(milliseconds: 240),
      pageBuilder: (_, __, ___) => child,
      transitionsBuilder: (context, animation, secondaryAnimation, pageChild) {
        final curved = CurvedAnimation(parent: animation, curve: Curves.easeOutCubic);
        return FadeTransition(
          opacity: curved,
          child: ScaleTransition(
            scale: Tween(begin: 0.98, end: 1.0).animate(curved),
            child: pageChild,
          ),
        );
      },
    );
  }
}
