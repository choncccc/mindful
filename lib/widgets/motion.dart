import 'dart:math' as math;

import 'package:flutter/material.dart';

/// True when the phone is set to remove animations.
bool reduceMotion(BuildContext context) =>
    MediaQuery.disableAnimationsOf(context);

/// Fades out the old child, then fades in the new one, so that text never
/// overlaps. Give each child a different key.
Widget fadeThrough(Widget child, Animation<double> animation) {
  final curved = CurvedAnimation(
    parent: animation,
    curve: const Interval(.45, 1, curve: Curves.easeOut),
  );
  return FadeTransition(
    opacity: curved,
    child: SlideTransition(
      position: Tween(
        begin: const Offset(0, .015),
        end: Offset.zero,
      ).animate(curved),
      child: child,
    ),
  );
}

/// Shrinks the old child away and pops the new one in.
Widget popIn(Widget child, Animation<double> animation) => ScaleTransition(
  scale: CurvedAnimation(
    parent: animation,
    curve: Curves.easeOutBack,
    reverseCurve: Curves.easeIn,
  ),
  child: child,
);

/// Slow cross-fade, used when leaving the splash and onboarding.
Route<void> fadeRoute(Widget page) => PageRouteBuilder<void>(
  transitionDuration: const Duration(milliseconds: 600),
  pageBuilder: (_, _, _) => page,
  transitionsBuilder: (_, animation, _, child) => FadeTransition(
    opacity: CurvedAnimation(parent: animation, curve: Curves.easeInOut),
    child: child,
  ),
);

/// A list whose items rise in one after another when the screen opens. Items
/// scrolled into view later are simply there.
class StaggeredList extends StatefulWidget {
  const StaggeredList({
    super.key,
    required this.padding,
    required this.children,
  });

  final EdgeInsets padding;
  final List<Widget> children;

  @override
  State<StaggeredList> createState() => _StaggeredListState();
}

class _StaggeredListState extends State<StaggeredList>
    with SingleTickerProviderStateMixin {
  late final _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 850),
  )..forward();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => ListView(
    padding: widget.padding,
    children: [
      for (final (i, child) in widget.children.indexed)
        child is SizedBox ? child : _item(math.min(i, 9), child),
    ],
  );

  Widget _item(int order, Widget child) {
    final start = order * .06;
    final animation = _controller.drive(
      CurveTween(curve: Interval(start, start + .45, curve: Curves.easeOut)),
    );
    return AnimatedBuilder(
      animation: animation,
      builder: (_, child) => Transform.translate(
        offset: Offset(0, 18 * (1 - animation.value)),
        child: Opacity(opacity: animation.value, child: child),
      ),
      child: child,
    );
  }
}

/// Makes a picture rise and fall as if it were breathing.
class Floating extends StatefulWidget {
  const Floating({super.key, this.distance = 5, required this.child});

  final double distance;
  final Widget child;

  @override
  State<Floating> createState() => _FloatingState();
}

class _FloatingState extends State<Floating>
    with SingleTickerProviderStateMixin {
  late final _controller = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 4),
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (reduceMotion(context)) {
      _controller.reset();
    } else if (!_controller.isAnimating) {
      _controller.repeat(reverse: true);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => RepaintBoundary(
    child: AnimatedBuilder(
      animation: _controller,
      builder: (_, child) => Transform.translate(
        offset: Offset(
          0,
          -widget.distance * Curves.easeInOut.transform(_controller.value),
        ),
        child: child,
      ),
      child: widget.child,
    ),
  );
}

/// Rings that open for the in-breath and close for a longer out-breath. It
/// moves only after the user starts it.
class BreathingGuide extends StatefulWidget {
  const BreathingGuide({super.key, required this.color, required this.child});

  /// 4 seconds in and 6 seconds out, with no hold.
  static const cycle = Duration(seconds: 10);
  static const inhale = .4;

  final Color color;
  final Widget child;

  @override
  State<BreathingGuide> createState() => _BreathingGuideState();
}

class _BreathingGuideState extends State<BreathingGuide>
    with SingleTickerProviderStateMixin {
  // Keeps its pace when the phone removes animations: here the pace is the
  // exercise, and speeding it up would be wrong.
  late final _controller = AnimationController(
    vsync: this,
    duration: BreathingGuide.cycle,
    animationBehavior: AnimationBehavior.preserve,
  );
  bool _running = false;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _toggle() {
    setState(() => _running = !_running);
    if (_running) {
      _controller
        ..value = 0
        ..repeat();
    } else {
      // Close the rings from wherever they are.
      const quick = Duration(milliseconds: 600);
      _controller.value < BreathingGuide.inhale
          ? _controller.animateBack(0, duration: quick)
          : _controller.animateTo(1, duration: quick);
    }
  }

  double get _open {
    final t = _controller.value;
    const inhale = BreathingGuide.inhale;
    return Curves.easeInOut.transform(
      t < inhale ? t / inhale : (1 - t) / (1 - inhale),
    );
  }

  @override
  Widget build(BuildContext context) => Column(
    children: [
      SizedBox.square(
        dimension: 230,
        child: AnimatedBuilder(
          animation: _controller,
          builder: (_, child) => Stack(
            alignment: Alignment.center,
            children: [
              for (final (size, alpha) in const [(228.0, .14), (184.0, .22)])
                Container(
                  width: 124 + (size - 124) * _open,
                  height: 124 + (size - 124) * _open,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    // Invisible when closed, so nothing shows behind the
                    // icon while it flies in.
                    color: widget.color.withValues(
                      alpha: alpha * math.min(1, _open * 5),
                    ),
                  ),
                ),
              child!,
            ],
          ),
          child: widget.child,
        ),
      ),
      const SizedBox(height: 6),
      AnimatedBuilder(
        animation: _controller,
        builder: (context, _) {
          final label = !_running
              ? 'Follow the circle'
              : _controller.value < BreathingGuide.inhale
              ? 'Breathe in'
              : 'Breathe out';
          return Semantics(
            liveRegion: _running,
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 500),
              transitionBuilder: fadeThrough,
              child: Text(
                label,
                key: ValueKey(label),
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.titleLarge,
              ),
            ),
          );
        },
      ),
      const SizedBox(height: 12),
      OutlinedButton.icon(
        onPressed: _toggle,
        icon: Icon(_running ? Icons.stop_rounded : Icons.play_arrow_rounded),
        label: Text(_running ? 'Stop' : 'Start breathing'),
      ),
    ],
  );
}
