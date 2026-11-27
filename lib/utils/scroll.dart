import 'package:flutter/material.dart';

/// Scrolls a keyed section into view, tolerant of the target not being
/// mounted yet (avoids the `!` force-unwrap crash the old navbar/hero code
/// had on `_contactKey.currentContext!`).
Future<void> scrollToSection(GlobalKey key) async {
  final context = key.currentContext;
  if (context == null) return;
  await Scrollable.ensureVisible(
    context,
    duration: const Duration(milliseconds: 500),
    curve: Curves.easeInOutCubic,
  );
}

/// Minimal analytics hook (PRD §31). Optional for V1 — wire this up to
/// Firebase Analytics / Mixpanel / GA later. For now it just logs, so the
/// call sites (resume_click, project_open, etc.) are already in place.
void trackEvent(String name, [Map<String, Object?> params = const {}]) {
  debugPrint('[analytics] $name ${params.isEmpty ? '' : params}');
}
