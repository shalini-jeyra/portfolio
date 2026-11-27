import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../app/theme.dart';
import '../../data/personal_info.dart';

/// A brief name-card moment before the real page mounts — the "loading →
/// reveal" beat that makes an entrance feel directed instead of the page
/// just being there. The real content (and its own hero stagger animation)
/// only mounts once this dismisses, so the two don't run underneath each
/// other unseen.
///
/// Respects reduced motion: skips straight to the real content.
class IntroSplash extends StatefulWidget {
  final Widget child;
  const IntroSplash({super.key, required this.child});

  @override
  State<IntroSplash> createState() => _IntroSplashState();
}

class _IntroSplashState extends State<IntroSplash> {
  bool _revealed = false;
  bool _splashVisible = true;
  bool _started = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_started) return;
    _started = true;

    if (MediaQuery.of(context).disableAnimations) {
      _revealed = true;
      _splashVisible = false;
      return;
    }

    Future.delayed(const Duration(milliseconds: 1000), () {
      if (!mounted) return;
      setState(() => _revealed = true);
      Future.delayed(const Duration(milliseconds: 450), () {
        if (!mounted) return;
        setState(() => _splashVisible = false);
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        if (_revealed) widget.child else const ColoredBox(color: AppColors.background),
        if (_splashVisible)
          IgnorePointer(
            child: AnimatedOpacity(
              opacity: _revealed ? 0 : 1,
              duration: const Duration(milliseconds: 450),
              curve: Curves.easeInOut,
              child: const _SplashCard(),
            ),
          ),
      ],
    );
  }
}

class _SplashCard extends StatelessWidget {
  const _SplashCard();

  @override
  Widget build(BuildContext context) {
    const info = PersonalData.info;
    return ColoredBox(
      color: AppColors.background,
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              info.name,
              style: Theme.of(context).textTheme.displaySmall?.copyWith(letterSpacing: -0.5),
            ).animate().fadeIn(duration: 450.ms).slideY(
                  begin: 0.15,
                  end: 0,
                  duration: 450.ms,
                  curve: Curves.easeOutCubic,
                ),
            const SizedBox(height: 18),
            const _DrawnRule().animate(delay: 300.ms).fadeIn(duration: 300.ms),
          ],
        ),
      ),
    );
  }
}

/// A thin rule that grows in from zero width — the "underline draws itself"
/// beat, tied to the wordmark rather than decorative on its own.
class _DrawnRule extends StatelessWidget {
  const _DrawnRule();

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 64),
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeOutCubic,
      builder: (context, width, child) {
        return Container(
          width: width,
          height: 2,
          decoration: const BoxDecoration(gradient: AppColors.goldGradient),
        );
      },
    );
  }
}
