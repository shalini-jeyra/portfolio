import 'package:flutter/material.dart';
import '../../app/theme.dart';
import '../../utils/scroll.dart';
import '../../widgets/hero/credibility_strip.dart';
import '../../widgets/hero/hero_section.dart';
import '../../widgets/navigation/navbar.dart';
import '../../widgets/engineering/engineering_snapshot_section.dart';
import '../../widgets/experience/experience_section.dart';
import '../../widgets/contact/contact_section.dart';
import '../../widgets/shared/footer.dart';
import '../../widgets/shared/grain_overlay.dart';
import '../../widgets/shared/intro_splash.dart';
import '../about/about_section.dart';
import 'selected_work_section.dart';

/// Homepage architecture — PRD §6:
/// Nav → Hero → Credibility → Selected Work → Engineering → Experience →
/// About → Contact → Footer.
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _scrollController = ScrollController();
  final _workKey = GlobalKey();
  final _experienceKey = GlobalKey();
  final _aboutKey = GlobalKey();
  final _contactKey = GlobalKey();

  late final Map<String, GlobalKey> _sectionKeys;

  // Drives the scrollspy nav underline — updated as the user scrolls
  // rather than only reacting to hover, so the nav actually reflects
  // where you are on the page (the pattern from Brittany Chiang's site).
  String _activeSection = 'work';

  @override
  void initState() {
    super.initState();
    _sectionKeys = {
      'work': _workKey,
      'experience': _experienceKey,
      'about': _aboutKey,
      'contact': _contactKey,
    };
    _scrollController.addListener(_updateActiveSection);
  }

  void _updateActiveSection() {
    const navBarHeight = 96.0; // navbar height + a little breathing room
    String? best;
    double bestTop = double.negativeInfinity;

    for (final entry in _sectionKeys.entries) {
      final renderObject = entry.value.currentContext?.findRenderObject();
      if (renderObject is! RenderBox || !renderObject.attached) continue;
      final top = renderObject.localToGlobal(Offset.zero).dy;
      if (top <= navBarHeight && top > bestTop) {
        bestTop = top;
        best = entry.key;
      }
    }

    if (best != null && best != _activeSection) {
      setState(() => _activeSection = best!);
    }
  }

  @override
  void dispose() {
    _scrollController.removeListener(_updateActiveSection);
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return IntroSplash(
      child: Scaffold(
        appBar: PortfolioNavBar(
          sectionKeys: _sectionKeys,
          activeSection: _activeSection,
        ),
        body: Stack(
          children: [
            Positioned.fill(child: CustomPaint(painter: _BgPainter())),
            const Positioned.fill(child: GrainOverlay()),
            SingleChildScrollView(
              controller: _scrollController,
              child: Column(
                children: [
                  HeroSection(onViewWorkTap: () => scrollToSection(_workKey)),
                  const CredibilityStrip(),
                  KeyedSubtree(key: _workKey, child: const SelectedWorkSection()),
                  const EngineeringSnapshotSection(),
                  KeyedSubtree(key: _experienceKey, child: const ExperienceSection()),
                  KeyedSubtree(key: _aboutKey, child: const AboutSection()),
                  KeyedSubtree(key: _contactKey, child: const ContactSection()),
                  const PortfolioFooter(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// A faint blueprint grid rather than gradient "mood lighting" — this is
/// meant to read as a technical drawing / schematic, echoing the
/// "Architecture" language already used in the Engineering Snapshot copy,
/// rather than a decorative glow with no connection to the subject.
class _BgPainter extends CustomPainter {
  static const _cellSize = 64.0;

  @override
  void paint(Canvas canvas, Size size) {
    final gridPaint = Paint()
      ..color = AppColors.goldAccent.withOpacity(0.035)
      ..strokeWidth = 1;

    for (double x = 0; x < size.width; x += _cellSize) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), gridPaint);
    }
    for (double y = 0; y < size.height; y += _cellSize) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), gridPaint);
    }

    // Deliberately no radial "glow" behind the hero. A soft accent-colored
    // light bloom on a near-black page is decoration standing in for
    // hierarchy, and it's one of the tells this redesign is removing — the
    // grid alone carries the schematic idea.
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
