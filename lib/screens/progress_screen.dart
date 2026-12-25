import 'package:flutter/material.dart';

import '../data/app_state.dart';
import '../data/content.dart';
import '../theme.dart';
import '../widgets/common.dart';
import '../widgets/motion.dart';
import 'learn_screen.dart';

enum _Section { overview, mood, learn }

class ProgressScreen extends StatefulWidget {
  const ProgressScreen({super.key, required this.onBack});

  final VoidCallback onBack;

  @override
  State<ProgressScreen> createState() => _ProgressScreenState();
}

class _ProgressScreenState extends State<ProgressScreen> {
  _Section _section = _Section.overview;

  void _open(_Section section) => setState(() => _section = section);

  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);
    return PageBody(
      title: 'Your Progress',
      subtitle: 'Small steps make a big difference.',
      onBack: widget.onBack,
      children: [
        Row(
          children: [
            for (final section in _Section.values)
              Expanded(
                flex: section == _Section.overview ? 5 : 4,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 3),
                  child: _TabPill(
                    label: switch (section) {
                      _Section.overview => 'Overview',
                      _Section.mood => 'Mood',
                      _Section.learn => 'Learn',
                    },
                    selected: section == _section,
                    onTap: () => _open(section),
                  ),
                ),
              ),
          ],
        ),
        const SizedBox(height: 24),
        AnimatedSwitcher(
          duration: const Duration(milliseconds: 350),
          transitionBuilder: fadeThrough,
          layoutBuilder: (current, previous) => Stack(
            children: [
              for (final old in previous)
                Positioned(
                  top: 0,
                  left: 0,
                  right: 0,
                  child: IgnorePointer(child: old),
                ),
              ?current,
            ],
          ),
          child: Column(
            key: ValueKey(_section),
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: switch (_section) {
              _Section.overview => _overview(state),
              _Section.mood => _mood(state),
              _Section.learn => [
                _Title(
                  'Your reading',
                  '${state.articlesRead.length} of ${articles.length} topics opened',
                ),
                const ArticleList(showRead: true),
              ],
            },
          ),
        ),
      ],
    );
  }

  List<Widget> _overview(AppState state) {
    final weeks = state.completedWeeks;
    return [
      _Title(
        'Activity History',
        '${weeks.length} of ${AppState.programWeeks} weeks completed',
      ),
      SoftCard(
        child: Column(
          children: [
            for (var w = 1; w <= AppState.programWeeks; w++)
              _WeekMark(week: w, done: weeks.contains(w)),
          ],
        ),
      ),
      const SizedBox(height: 28),
      const _Title('Mood Tracker', 'How are you feeling today?'),
      const _MoodPicker(),
      const SizedBox(height: 28),
      SoftCard(
        onTap: () => _open(_Section.mood),
        child: const Row(
          children: [
            CircleAvatar(
              radius: 27,
              backgroundColor: Color(0xFFF8C6EC),
              child: Icon(
                Icons.calendar_month_outlined,
                size: 30,
                color: Color(0xFF5A1A5E),
              ),
            ),
            SizedBox(width: 14),
            Expanded(child: _Title('Weekly Summary', 'View your progress')),
            Icon(Icons.chevron_right_rounded, color: AppColors.navy),
          ],
        ),
      ),
    ];
  }

  List<Widget> _mood(AppState state) {
    final text = Theme.of(context).textTheme;
    final now = DateTime.now();
    final days = [
      for (var i = 6; i >= 0; i--) DateTime(now.year, now.month, now.day - i),
    ];
    final finished = days.fold(
      0,
      (sum, d) => sum + (state.activities[AppState.dayKey(d)]?.length ?? 0),
    );
    const names = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
    return [
      const _Title('Today', 'How are you feeling today?'),
      const _MoodPicker(),
      const SizedBox(height: 28),
      _Title(
        'Last 7 days',
        '$finished ${finished == 1 ? 'activity' : 'activities'} finished',
      ),
      SoftCard(
        child: Row(
          children: [
            for (final day in days)
              Expanded(
                child: Column(
                  children: [
                    MoodFace(state.moods[AppState.dayKey(day)], size: 34),
                    const SizedBox(height: 6),
                    FittedBox(
                      child: Text(
                        names[day.weekday - 1],
                        style: text.bodySmall,
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    ];
  }
}

class _Title extends StatelessWidget {
  const _Title(this.title, this.subtitle);

  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: text.titleLarge?.copyWith(fontSize: 19)),
          Text(subtitle, style: text.bodyMedium),
        ],
      ),
    );
  }
}

class _TabPill extends StatelessWidget {
  const _TabPill({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Semantics(
    selected: selected,
    button: true,
    child: Material(
      animationDuration: const Duration(milliseconds: 250),
      color: selected ? const Color(0xFF14786A) : AppColors.cream,
      borderRadius: BorderRadius.circular(22),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Container(
          height: 48,
          alignment: Alignment.center,
          padding: const EdgeInsets.symmetric(horizontal: 6),
          child: FittedBox(
            child: Text(
              label,
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w700,
                color: selected ? Colors.white : AppColors.muted,
              ),
            ),
          ),
        ),
      ),
    ),
  );
}

class _WeekMark extends StatelessWidget {
  const _WeekMark({required this.week, required this.done});

  final int week;
  final bool done;

  @override
  Widget build(BuildContext context) => Semantics(
    label:
        'Week $week, ${weekTitle(week)}, ${done ? 'completed' : 'not completed'}',
    excludeSemantics: true,
    child: Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          AnimatedContainer(
            duration: const Duration(milliseconds: 400),
            width: 30,
            height: 30,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: done ? AppColors.green : const Color(0xFFE2D5D3),
            ),
            child: AnimatedScale(
              scale: done ? 1 : 0,
              duration: const Duration(milliseconds: 450),
              curve: Curves.easeOutBack,
              child: const Icon(
                Icons.check_rounded,
                size: 20,
                color: Colors.white,
              ),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Week $week',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
                Text(
                  weekTitle(week),
                  style: Theme.of(
                    context,
                  ).textTheme.titleMedium?.copyWith(color: AppColors.navy),
                ),
              ],
            ),
          ),
        ],
      ),
    ),
  );
}

class _MoodPicker extends StatelessWidget {
  const _MoodPicker();

  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);
    final text = Theme.of(context).textTheme;
    return Row(
      children: [
        for (final mood in Mood.values)
          Expanded(
            child: Semantics(
              button: true,
              selected: state.todayMood == mood,
              child: InkWell(
                borderRadius: BorderRadius.circular(16),
                onTap: () => state.setTodayMood(mood),
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  child: Column(
                    children: [
                      AnimatedContainer(
                        duration: const Duration(milliseconds: 250),
                        padding: const EdgeInsets.all(3),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            width: 3,
                            color: state.todayMood == mood
                                ? AppColors.teal
                                : Colors.transparent,
                          ),
                        ),
                        child: AnimatedScale(
                          scale: state.todayMood == mood ? 1 : .88,
                          duration: const Duration(milliseconds: 350),
                          curve: Curves.easeOutBack,
                          child: MoodFace(mood, size: 46),
                        ),
                      ),
                      const SizedBox(height: 2),
                      FittedBox(child: Text(mood.label, style: text.bodySmall)),
                    ],
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}

/// A drawn face, or an empty circle when no mood was logged.
class MoodFace extends StatelessWidget {
  const MoodFace(this.mood, {super.key, required this.size});

  final Mood? mood;
  final double size;

  @override
  Widget build(BuildContext context) =>
      CustomPaint(size: Size.square(size), painter: _FacePainter(mood));
}

class _FacePainter extends CustomPainter {
  const _FacePainter(this.mood);

  final Mood? mood;

  @override
  void paint(Canvas canvas, Size size) {
    final s = size.width;
    final mood = this.mood;
    canvas.drawCircle(
      Offset(s / 2, s / 2),
      s / 2,
      Paint()..color = mood?.color ?? const Color(0xFFECE2DE),
    );
    if (mood == null) return;

    final ink = Paint()..color = const Color(0xFF3A2140);
    canvas.drawCircle(Offset(s * .34, s * .4), s * .055, ink);
    canvas.drawCircle(Offset(s * .66, s * .4), s * .055, ink);

    // How far the middle of the mouth sits below (+) or above (-) its corners.
    final bend = switch (mood) {
      Mood.great => .26,
      Mood.good => .16,
      Mood.okay => 0.0,
      Mood.low => -.13,
      Mood.veryLow => -.24,
    };
    final y = s * (.66 - bend * .35);
    canvas.drawPath(
      Path()
        ..moveTo(s * .31, y)
        ..quadraticBezierTo(s * .5, y + s * bend * 1.4, s * .69, y),
      Paint()
        ..color = ink.color
        ..style = PaintingStyle.stroke
        ..strokeCap = StrokeCap.round
        ..strokeWidth = s * .055,
    );
  }

  @override
  bool shouldRepaint(_FacePainter old) => old.mood != mood;
}
