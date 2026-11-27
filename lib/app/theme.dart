import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Design tokens.
///
/// Restraint is the design here. The reference point is an editorial studio
/// site (phenomenonstudio.com): a neutral near-black ground, warm white type,
/// square corners, and a *single* accent that appears rarely enough to still
/// mean something. Roughly 95% of the page is two colors.
///
/// Three things are deliberately avoided because together they are the most
/// recognizable AI-generated dark-site signature: a blue-cast near-black, a
/// lone saturated acid-green/vermilion pop, and rounded cards everywhere.
///   - the ground is neutral (no blue cast) and slightly warm-leaning
///   - the accent is a low-chroma sand rather than a saturated pop
///   - corners are square; hierarchy comes from type and space, not radii
///
/// Color still carries meaning, but it does less work than before — the
/// status system is now near-monochrome, with the label text doing the
/// talking and hue reserved for the one case that genuinely needs flagging
/// (AI-assisted work, PRD §33).
class AppColors {
  // Surfaces — neutral ink, no blue cast.
  static const Color background = Color(0xFF0A0C0E);
  static const Color surface = Color(0xFF121417);
  static const Color surfaceElevated = Color(0xFF191C1F);
  static const Color divider = Color(0xFF1E2226);
  static const Color cardBorder = Color(0xFF272B30);

  // Text — warm white, so it doesn't read as cold "terminal blue-grey".
  static const Color offWhite = Color(0xFFF2F0EC);
  static const Color offWhiteMuted = Color(0xFF8E8B86);

  // The single accent: a low-chroma warm sand. Used sparingly — CTAs,
  // eyebrows, active nav, "shipped" status. Field names are unchanged so
  // the ~30 existing call sites don't need touching.
  static const Color goldAccent = Color(0xFFE4CFA8);
  static const Color goldAccentLight = Color(0xFFF2E7D0);

  // Cool blue-grey — reserved for the AI-assisted / experiment disclosure,
  // the one status that benefits from reading as clearly "not the default".
  static const Color statusExperiment = Color(0xFF9FB3C8);

  // Deeper sand — personal / community work. Same family as the accent on
  // purpose; these are the two "this is mine" surfaces.
  static const Color statusPersonal = Color(0xFFC9AE7E);

  static const Color focusRing = Color(0xFFE4CFA8);

  /// Flat by design. Kept as a gradient type only so existing call sites
  /// compile; the two stops are near-identical so it renders as a solid.
  /// Gradient fills are part of the look this palette is moving away from.
  static const LinearGradient goldGradient = LinearGradient(
    colors: [goldAccent, goldAccent],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient beaconGradient = LinearGradient(
    colors: [statusPersonal, statusPersonal],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient bgGradient = LinearGradient(
    colors: [background, background],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}

/// Corner radius, as a token rather than a magic number at 21 call sites.
/// Square is the point — see the class comment on [AppColors].
class AppRadii {
  /// Cards, buttons, chips, image frames. Square.
  static const double card = 0;

  /// Same value, exposed separately so a future "soften the chips only"
  /// decision has an obvious place to land.
  static const double chip = 0;
}

class AppTheme {
  static ThemeData get theme {
    return ThemeData(
      scaffoldBackgroundColor: AppColors.background,
      focusColor: AppColors.focusRing,
      colorScheme: const ColorScheme.dark(
        surface: AppColors.surface,
        primary: AppColors.goldAccent,
        secondary: AppColors.statusPersonal,
        onSurface: AppColors.offWhite,
      ),
      // One family throughout. Bricolage Grotesque is a variable grotesque
      // with enough irregularity in its letterforms to carry the page's
      // personality on its own — which is what lets the palette stay almost
      // monochrome. Hierarchy comes from size, weight and tracking, not from
      // switching typefaces.
      textTheme: GoogleFonts.bricolageGrotesqueTextTheme().copyWith(
        // Display sizes are large but *not* bold — w500 at a tight negative
        // tracking, the way the reference sets its hero. Cranking these to
        // w700 is what makes big type read as shouty rather than composed.
        displayLarge: GoogleFonts.bricolageGrotesque(
          fontSize: 72,
          fontWeight: FontWeight.w500,
          color: AppColors.offWhite,
          height: 1.05,
          letterSpacing: -2.2,
        ),
        displayMedium: GoogleFonts.bricolageGrotesque(
          fontSize: 52,
          fontWeight: FontWeight.w500,
          color: AppColors.offWhite,
          height: 1.08,
          letterSpacing: -1.4,
        ),
        displaySmall: GoogleFonts.bricolageGrotesque(
          fontSize: 38,
          fontWeight: FontWeight.w500,
          color: AppColors.offWhite,
          height: 1.12,
          letterSpacing: -0.9,
        ),
        // Card/nav titles pick up a little more weight, since they compete
        // with body copy around them rather than sitting in open space.
        headlineLarge: GoogleFonts.bricolageGrotesque(
          fontSize: 26,
          fontWeight: FontWeight.w600,
          color: AppColors.offWhite,
          height: 1.2,
          letterSpacing: -0.5,
        ),
        headlineMedium: GoogleFonts.bricolageGrotesque(
          fontSize: 20,
          fontWeight: FontWeight.w600,
          color: AppColors.offWhite,
          height: 1.25,
          letterSpacing: -0.3,
        ),
        bodyLarge: GoogleFonts.bricolageGrotesque(
          fontSize: 16,
          fontWeight: FontWeight.w400,
          color: AppColors.offWhiteMuted,
          height: 1.65,
        ),
        bodyMedium: GoogleFonts.bricolageGrotesque(
          fontSize: 14,
          fontWeight: FontWeight.w400,
          color: AppColors.offWhiteMuted,
          height: 1.6,
        ),
        // Eyebrows, tags, metadata. Wide-tracked uppercase in the same
        // family — the mono it replaced was a legible choice, but a mono
        // eyebrow is also the single most common dev-portfolio tell, and
        // dropping it is most of what makes this stop looking templated.
        // Every SectionLabel, hero eyebrow, tag chip and meta row inherits
        // this automatically.
        labelLarge: GoogleFonts.bricolageGrotesque(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: AppColors.goldAccent,
          letterSpacing: 2.1,
        ),
      ),
    );
  }
}
