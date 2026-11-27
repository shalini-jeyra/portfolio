import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../app/theme.dart';
import '../../data/personal_info.dart';
import '../../utils/launch.dart';
import '../../utils/responsive.dart';
import '../../utils/scroll.dart';
import '../shared/common_widgets.dart';

/// PRD §21 — explicitly avoids "Let's create something amazing together!"
/// in favor of a specific, opinionated line about what you're looking for.
class ContactSection extends StatelessWidget {
  const ContactSection({super.key});

  Future<void> _launchUrl(String url, String event) async {
    trackEvent(event);
    await openExternalUrl(url);
  }

  @override
  Widget build(BuildContext context) {
    final info = PersonalData.info;
    final r = Responsive.of(context);
    return Container(
      padding: EdgeInsets.symmetric(horizontal: r.pagePadding, vertical: 80),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionLabel('Contact'),
          const SizedBox(height: 16),
          Text('Have a product worth building?',
              style: Theme.of(context).textTheme.displaySmall),
          const SizedBox(height: 16),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 560),
            child: Text(
              'I\'m interested in interesting mobile problems, ambitious '
              'products, and good engineering teams.',
              style: Theme.of(context)
                  .textTheme
                  .bodyLarge
                  ?.copyWith(fontSize: 17, height: 1.8),
            ),
          ),
          const SizedBox(height: 40),
          Wrap(
            spacing: 16,
            runSpacing: 16,
            children: [
              _ContactCard(
                icon: Icons.mail_outline_rounded,
                label: 'Email',
                value: info.email,
                onTap: () => _launchUrl('mailto:${info.email}', 'email_click'),
                copyValue: info.email,
              ),
              _ContactCard(
                icon: Icons.code_rounded,
                label: 'GitHub',
                value: 'github.com/${info.github.split('/').last}',
                onTap: () => _launchUrl(info.github, 'github_click'),
              ),
              _ContactCard(
                icon: Icons.business_center_outlined,
                label: 'LinkedIn',
                value: 'linkedin.com/in/${info.linkedin.split('/').last}',
                onTap: () => _launchUrl(info.linkedin, 'linkedin_click'),
              ),
              if (info.resumeUrl.isNotEmpty)
                _ContactCard(
                  icon: Icons.description_outlined,
                  label: 'Resume',
                  value: 'View full résumé ↗',
                  onTap: () => _launchUrl(info.resumeUrl, 'resume_click'),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ContactCard extends StatefulWidget {
  final IconData icon;
  final String label;
  final String value;
  final VoidCallback onTap;
  final String? copyValue;

  const _ContactCard({
    required this.icon,
    required this.label,
    required this.value,
    required this.onTap,
    this.copyValue,
  });

  @override
  State<_ContactCard> createState() => _ContactCardState();
}

class _ContactCardState extends State<_ContactCard> {
  bool _hovered = false;
  bool _copied = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: Semantics(
        button: true,
        label: '${widget.label}: ${widget.value}',
        child: Material(
          color: Colors.transparent,
          borderRadius: BorderRadius.circular(AppRadii.card),
          child: InkWell(
            onTap: widget.onTap,
            borderRadius: BorderRadius.circular(AppRadii.card),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: 260,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: _hovered ? AppColors.surfaceElevated : AppColors.surface,
                borderRadius: BorderRadius.circular(AppRadii.card),
                border: Border.all(
                  color: _hovered
                      ? AppColors.goldAccent.withOpacity(0.4)
                      : AppColors.cardBorder,
                ),
              ),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: AppColors.goldAccent.withOpacity(0.12),
                      borderRadius: BorderRadius.circular(AppRadii.card),
                    ),
                    child: Icon(widget.icon, size: 20, color: AppColors.goldAccent),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          widget.label,
                          style: Theme.of(context).textTheme.labelLarge?.copyWith(fontSize: 11),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          widget.value,
                          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                color: AppColors.offWhite,
                                fontSize: 13,
                              ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                  if (widget.copyValue != null)
                    Semantics(
                      button: true,
                      label: 'Copy ${widget.label.toLowerCase()}',
                      child: InkWell(
                        borderRadius: BorderRadius.circular(AppRadii.card),
                        onTap: () {
                          Clipboard.setData(ClipboardData(text: widget.copyValue!));
                          setState(() => _copied = true);
                          Future.delayed(const Duration(seconds: 2), () {
                            if (mounted) setState(() => _copied = false);
                          });
                        },
                        child: Padding(
                          padding: const EdgeInsets.all(4),
                          child: Icon(
                            _copied ? Icons.check_rounded : Icons.copy_rounded,
                            size: 16,
                            color: _copied ? const Color(0xFF4ADE80) : AppColors.offWhiteMuted,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
