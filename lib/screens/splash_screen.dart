import 'dart:async';

import 'package:flutter/material.dart';

import '../data/app_state.dart';
import '../theme.dart';
import '../widgets/common.dart';
import '../widgets/motion.dart';
import 'home_shell.dart';
import 'onboarding_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  Timer? _timer;
  late final _intro = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1400),
  );

  @override
  void initState() {
    super.initState();
    // The first frame is slow to draw and Android's launch screen covers it, so
    // start only once it is done.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _start();
    });
  }

  void _start() {
    _intro.forward();
    _timer = Timer(const Duration(milliseconds: 2300), () {
      final ready = AppScope.read(context).isSetUp;
      Navigator.of(context).pushReplacement(
        fadeRoute(ready ? const HomeShell() : const OnboardingScreen()),
      );
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _intro.dispose();
    super.dispose();
  }

  /// Android's launch screen already shows the logo, small and centered, so it
  /// moves up from there instead of fading in.
  Widget _risingLogo() {
    final animation = _intro.drive(
      CurveTween(curve: const Interval(0, .5, curve: Curves.easeInOutCubic)),
    );
    return AnimatedBuilder(
      animation: animation,
      builder: (_, child) => Transform.translate(
        offset: Offset(0, 110 * (1 - animation.value)),
        child: Transform.scale(
          scale: .62 + .38 * animation.value,
          child: child,
        ),
      ),
      child: const Art('logo', width: 210),
    );
  }

  /// Fades and grows [child] in during its share of the intro.
  Widget _reveal(double start, Widget child) {
    final animation = _intro.drive(
      CurveTween(curve: Interval(start, start + .5, curve: Curves.easeOut)),
    );
    return FadeTransition(
      opacity: animation,
      child: ScaleTransition(
        scale: animation.drive(Tween(begin: .9, end: 1)),
        child: child,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    const line = SizedBox(width: 90, child: Divider(color: AppColors.purple));
    return Backdrop(
      child: Scaffold(
        body: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              children: [
                _risingLogo(),
                const SizedBox(height: 24),
                _reveal(
                  .3,
                  Text(
                    'Mindful Mom,\nMindful Baby',
                    textAlign: TextAlign.center,
                    style: text.headlineLarge,
                  ),
                ),
                const SizedBox(height: 16),
                _reveal(
                  .4,
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      line,
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 10),
                        child: Art('heart', width: 22),
                      ),
                      line,
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                _reveal(
                  .5,
                  Text(
                    'Breathe. Be present.\nNurture yourself.',
                    textAlign: TextAlign.center,
                    style: text.bodyLarge?.copyWith(
                      fontStyle: FontStyle.italic,
                      color: AppColors.teal,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
