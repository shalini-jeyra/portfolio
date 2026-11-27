import 'package:flutter/material.dart';
import '../../app/theme.dart';
import '../../data/personal_info.dart';
import '../../utils/launch.dart';
import '../../utils/responsive.dart';
import '../../utils/scroll.dart';

class PortfolioFooter extends StatelessWidget {
  const PortfolioFooter({super.key});

  Future<void> _open(String url, String event) async {
    if (url.isEmpty) return;
    trackEvent(event);
    await openExternalUrl(url);
  }

  @override
  Widget build(BuildContext context) {
    final r = Responsive.of(context);
    final info = PersonalData.info;
    return Container(
      padding: EdgeInsets.symmetric(horizontal: r.pagePadding, vertical: 32),
      decoration: const BoxDecoration(
        border: Border(top: BorderSide(color: AppColors.divider)),
      ),
      child: Wrap(
        alignment: WrapAlignment.spaceBetween,
        spacing: 24,
        runSpacing: 12,
        children: [
          Text(
            '© ${DateTime.now().year} ${info.name}',
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          Wrap(
            spacing: 20,
            children: [
              _FooterLink(
                label: 'GitHub',
                onTap: () => _open(info.github, 'github_click'),
              ),
              _FooterLink(
                label: 'LinkedIn',
                onTap: () => _open(info.linkedin, 'linkedin_click'),
              ),
              _FooterLink(
                label: 'Resume',
                onTap: () => _open(info.resumeUrl, 'resume_click'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _FooterLink extends StatelessWidget {
  final String label;
  final VoidCallback onTap;
  const _FooterLink({required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: label,
      child: InkWell(
        onTap: onTap,
        child: Text(
          label,
          style: Theme.of(context)
              .textTheme
              .bodyMedium
              ?.copyWith(color: AppColors.offWhiteMuted),
        ),
      ),
    );
  }
}
