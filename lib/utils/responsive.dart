import 'package:flutter/material.dart';

/// Centralizes the breakpoints from PRD §27 so every section reads from the
/// same source instead of scattering ad-hoc `width > 900` checks.
enum DeviceType { mobile, tablet, desktop, largeDesktop }

class Breakpoints {
  static const double mobile = 320;
  static const double tablet = 768;
  static const double desktop = 1024;
  static const double largeDesktop = 1440;
}

class Responsive {
  final double width;
  const Responsive(this.width);

  factory Responsive.of(BuildContext context) =>
      Responsive(MediaQuery.of(context).size.width);

  DeviceType get deviceType {
    if (width >= Breakpoints.largeDesktop) return DeviceType.largeDesktop;
    if (width >= Breakpoints.desktop) return DeviceType.desktop;
    if (width >= Breakpoints.tablet) return DeviceType.tablet;
    return DeviceType.mobile;
  }

  bool get isMobile => deviceType == DeviceType.mobile;
  bool get isTablet => deviceType == DeviceType.tablet;
  bool get isDesktop =>
      deviceType == DeviceType.desktop || deviceType == DeviceType.largeDesktop;
  bool get isLargeDesktop => deviceType == DeviceType.largeDesktop;

  /// Convenience for the common "wide vs. narrow" split used throughout
  /// the section widgets.
  bool get isWide => width >= Breakpoints.tablet;

  /// Horizontal page padding that scales down gracefully to 320px.
  double get pagePadding {
    switch (deviceType) {
      case DeviceType.largeDesktop:
        return 120;
      case DeviceType.desktop:
        return 80;
      case DeviceType.tablet:
        return 40;
      case DeviceType.mobile:
        return 20;
    }
  }

  /// Clamps content to a readable max width on very large screens.
  double get maxContentWidth => 1240;
}

/// Respects the OS-level "reduce motion" preference (PRD §28). Wrap any
/// nontrivial animation duration with this so it collapses to ~0 when the
/// user has asked for reduced motion.
Duration reducedMotionAware(BuildContext context, Duration duration) {
  final disable = MediaQuery.of(context).disableAnimations;
  return disable ? Duration.zero : duration;
}
