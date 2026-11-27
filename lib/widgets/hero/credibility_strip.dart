import 'package:flutter/material.dart';
import '../../app/theme.dart';
import '../../data/personal_info.dart';
import '../../utils/responsive.dart';

/// PRD §8 — substantiated stats only, immediately below the hero.
class CredibilityStrip extends StatelessWidget {
  const CredibilityStrip({super.key});

  @override
  Widget build(BuildContext context) {
    final r = Responsive.of(context);
    return Container(
      padding: EdgeInsets.symmetric(horizontal: r.pagePadding, vertical: 28),
      decoration: const BoxDecoration(
        border: Border(
          top: BorderSide(color: AppColors.divider),
          bottom: BorderSide(color: AppColors.divider),
        ),
      ),
      child: Wrap(
        spacing: 32,
        runSpacing: 20,
        children: PersonalData.credibilityStrip
            .map(
              (stat) => SizedBox(
                width: r.isWide ? 220 : double.infinity,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      stat.value,
                      style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                            color: AppColors.goldAccent,
                          ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      stat.label,
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ],
                ),
              ),
            )
            .toList(),
      ),
    );
  }
}
