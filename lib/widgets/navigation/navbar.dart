import 'package:flutter/material.dart';
import '../../app/theme.dart';
import '../../data/personal_info.dart';
import '../../utils/launch.dart';
import '../../utils/responsive.dart';
import '../../utils/scroll.dart';
import '../shared/common_widgets.dart';

/// PRD §5 — "Do not overcrowd the navbar." Work / Experience / About plus a
/// resume link, that's it. GitHub/LinkedIn are optional icon-only links.
class PortfolioNavBar extends StatelessWidget implements PreferredSizeWidget {
  final Map<String, GlobalKey> sectionKeys;
  final String activeSection;

  const PortfolioNavBar({
    super.key,
    required this.sectionKeys,
    this.activeSection = 'work',
  });

  @override
  Size get preferredSize => const Size.fromHeight(72);

  Future<void> _openResume() async {
    trackEvent('resume_click', {'source': 'navbar'});
    await openExternalUrl(PersonalData.info.resumeUrl);
  }

  @override
  Widget build(BuildContext context) {
    final r = Responsive.of(context);
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      color: AppColors.background.withOpacity(0.92),
      padding: EdgeInsets.symmetric(horizontal: r.pagePadding, vertical: 12),
      child: Row(
        children: [
          Text(
            PersonalData.info.name.split(' ').first.toUpperCase(),
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  letterSpacing: 1,
                ),
          ),
          const Spacer(),
          if (r.isWide) ...[
            NavItem(
              label: 'Work',
              active: activeSection == 'work',
              onTap: () => scrollToSection(sectionKeys['work']!),
            ),
            NavItem(
              label: 'Experience',
              active: activeSection == 'experience',
              onTap: () => scrollToSection(sectionKeys['experience']!),
            ),
            NavItem(
              label: 'About',
              active: activeSection == 'about',
              onTap: () => scrollToSection(sectionKeys['about']!),
            ),
            const SizedBox(width: 8),
            GhostButton(
              label: 'Resume ↗',
              onTap: _openResume,
            ),
          ] else
            _MobileMenu(sectionKeys: sectionKeys, onResumeTap: _openResume),
        ],
      ),
    );
  }
}

/// Compact menu for narrow viewports — a single `<768px` breakpoint doesn't
/// have room for four nav items plus a resume button (PRD §27 mobile is
/// designed, not just a squeeze of desktop).
class _MobileMenu extends StatelessWidget {
  final Map<String, GlobalKey> sectionKeys;
  final VoidCallback onResumeTap;

  const _MobileMenu({required this.sectionKeys, required this.onResumeTap});

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: 'Open navigation menu',
      child: PopupMenuButton<String>(
        icon: const Icon(Icons.menu_rounded, color: AppColors.offWhite),
        color: AppColors.surfaceElevated,
        onSelected: (value) {
          if (value == 'resume') {
            onResumeTap();
          } else {
            scrollToSection(sectionKeys[value]!);
          }
        },
        itemBuilder: (context) => const [
          PopupMenuItem(value: 'work', child: Text('Work')),
          PopupMenuItem(value: 'experience', child: Text('Experience')),
          PopupMenuItem(value: 'about', child: Text('About')),
          PopupMenuItem(value: 'resume', child: Text('Resume ↗')),
        ],
      ),
    );
  }
}
