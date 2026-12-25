import 'package:flutter/material.dart';

import '../data/app_state.dart';
import '../data/content.dart';
import '../theme.dart';
import '../widgets/common.dart';
import '../widgets/motion.dart';
import '../widgets/music_player.dart';

class ActivitiesScreen extends StatelessWidget {
  const ActivitiesScreen({super.key, required this.onBack});

  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);
    final text = Theme.of(context).textTheme;
    final done = state.todayActivities;
    final week = state.currentWeek;
    final choosing = week >= firstChoiceWeek;
    final current = choosing
        ? weeklyActivities
              .where((a) => a.id == state.weeklyChoices[week])
              .firstOrNull
        : weeklyActivities[week - 1];

    void open(Activity activity) => Navigator.of(
      context,
    ).push(MaterialPageRoute<void>(builder: (_) => ActivityScreen(activity)));
    void openCurrent() =>
        current == null ? showWeeklyChoice(context) : open(current);

    void explainLock(int locked) => ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(
            'Week $locked opens when week ${locked - 1} is finished.',
          ),
        ),
      );

    Widget card(Activity a, {String? label, int? lockedWeek}) => ListCard(
      icon: a.icon,
      iconColor: a.accent,
      tint: a.tint,
      color: a.card,
      label: label,
      title: a.title,
      subtitle: a.subtitle,
      done: done.contains(a.id),
      locked: lockedWeek != null,
      heroTag: 'activity-${a.id}',
      onTap: () => lockedWeek == null ? open(a) : explainLock(lockedWeek),
    );

    final choiceCard = ListCard(
      icon: Icons.volunteer_activism_rounded,
      iconColor: const Color(0xFF8C1763),
      tint: const Color(0xFFFFCDE8),
      color: const Color(0xFFFFF0F4),
      label: choosing ? 'Week $week • This week' : 'Week $firstChoiceWeek',
      title: choiceWeekTitle,
      subtitle: !choosing
          ? 'Choose an activity from weeks 1 to 7.'
          : current == null
          ? 'Tap to choose your activity for this week.'
          : 'Your choice: ${current.title}',
      done: choosing && current != null && done.contains(current.id),
      locked: !choosing,
      onTap: choosing ? openCurrent : () => explainLock(firstChoiceWeek),
    );

    return PageBody(
      title: 'Mindfulness Activities',
      subtitle: 'A new activity each week, at your own pace.',
      onBack: onBack,
      children: [
        if (choosing) ...[
          choiceCard,
          if (current != null)
            Center(
              child: TextButton(
                onPressed: () => showWeeklyChoice(context),
                child: const Text("Change this week's activity"),
              ),
            ),
          card(mindfulnessPlan),
          const SizedBox(height: 8),
        ],
        for (final (i, a) in weeklyActivities.indexed)
          card(
            a,
            lockedWeek: i + 1 > week ? i + 1 : null,
            label: i + 1 == week
                ? 'Week ${i + 1} • This week'
                : 'Week ${i + 1}',
          ),
        if (!choosing) choiceCard,
        const SizedBox(height: 8),
        Center(
          child: FilledButton.icon(
            onPressed: openCurrent,
            icon: const Icon(Icons.play_arrow_rounded),
            label: const Text('Start Activity'),
          ),
        ),
        const SizedBox(height: 28),
        Text('More practices', style: text.titleLarge?.copyWith(fontSize: 19)),
        const SizedBox(height: 12),
        for (final a in moreActivities) card(a),
      ],
    );
  }
}

/// Asks which of the seven activities to practice this week.
Future<void> showWeeklyChoice(BuildContext context) {
  final state = AppScope.read(context);
  final week = state.currentWeek;
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    showDragHandle: true,
    backgroundColor: AppColors.background,
    builder: (context) {
      final text = Theme.of(context).textTheme;
      return SafeArea(
        top: false,
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'Week $week: $choiceWeekTitle',
                textAlign: TextAlign.center,
                style: text.titleLarge,
              ),
              const SizedBox(height: 4),
              Text(
                'Which activity would you like to practice this week?',
                textAlign: TextAlign.center,
                style: text.bodyMedium,
              ),
              const SizedBox(height: 16),
              for (final a in weeklyActivities)
                ListCard(
                  icon: a.icon,
                  iconColor: a.accent,
                  tint: a.tint,
                  color: a.card,
                  title: a.title,
                  subtitle: a.subtitle,
                  onTap: () {
                    state.chooseActivity(week, a.id);
                    Navigator.of(context).pop();
                  },
                ),
            ],
          ),
        ),
      );
    },
  );
}

class ActivityScreen extends StatefulWidget {
  const ActivityScreen(this.activity, {super.key});

  final Activity activity;

  @override
  State<ActivityScreen> createState() => _ActivityScreenState();
}

class _ActivityScreenState extends State<ActivityScreen> {
  // Kept here because sections scrolled far away lose their own state.
  final _opened = <Section>{};

  // Also kept here, so music goes on while the user scrolls to the questions.
  // It stops when the user leaves the page.
  late final _music = MusicController([
    for (final section in widget.activity.sections) ...section.songs,
  ]);

  @override
  void dispose() {
    _music.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final activity = widget.activity;
    return SubPage(
      title: activity.title,
      subtitle: activity.subtitle,
      children: [
        Center(
          child: RoundIcon(
            icon: activity.icon,
            color: activity.accent,
            tint: activity.tint,
            size: 124,
            heroTag: 'activity-${activity.id}',
          ),
        ),
        const SizedBox(height: 22),
        for (final section in activity.sections)
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: _SectionCard(
              activity,
              section,
              music: _music,
              opened: _opened.contains(section),
              onOpened: (open) =>
                  open ? _opened.add(section) : _opened.remove(section),
            ),
          ),
        const SizedBox(height: 10),
        FilledButton(
          onPressed: () {
            AppScope.read(context).completeActivity(activity.id);
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Well done. Activity recorded.')),
            );
            Navigator.of(context).pop();
          },
          child: const Text("I've finished"),
        ),
      ],
    );
  }
}

class _SectionCard extends StatelessWidget {
  const _SectionCard(
    this.activity,
    this.section, {
    required this.music,
    required this.opened,
    required this.onOpened,
  });

  final Activity activity;
  final Section section;
  final MusicController music;
  final bool opened;
  final ValueChanged<bool> onOpened;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final heading = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (section.label != null)
          Text(
            section.label!,
            style: text.bodySmall?.copyWith(
              color: activity.accent,
              fontWeight: FontWeight.w800,
            ),
          ),
        if (section.heading.isNotEmpty)
          Text(section.heading, style: text.titleMedium),
      ],
    );
    final content = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (section.body != null)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 6),
            child: Text(section.body!, style: text.bodyLarge),
          ),
        if (section.breathingGuide)
          BreathingGuide(
            color: activity.accent,
            child: RoundIcon(
              icon: activity.icon,
              color: activity.accent,
              tint: activity.tint,
              size: 124,
            ),
          ),
        if (section.songs.isNotEmpty) SongList(music, color: activity.accent),
        for (final (i, point) in section.points.indexed)
          _point(text, i + 1, point),
        for (final question in section.questions)
          _QuestionField(
            question,
            answerKey: '${activity.id}.${question.id}',
            tint: activity.tint,
          ),
      ],
    );
    if (!section.collapsed) {
      return SoftCard(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [heading, content],
        ),
      );
    }
    return SoftCard(
      padding: EdgeInsets.zero,
      child: ExpansionTile(
        initiallyExpanded: opened,
        onExpansionChanged: onOpened,
        shape: const Border(),
        collapsedShape: const Border(),
        iconColor: AppColors.navy,
        collapsedIconColor: AppColors.navy,
        tilePadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 6),
        childrenPadding: const EdgeInsets.fromLTRB(18, 0, 18, 18),
        title: heading,
        children: [content],
      ),
    );
  }

  Widget _point(TextTheme text, int number, (String, String) point) {
    final (title, body) = point;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (section.numbered)
            CircleAvatar(
              radius: 13,
              backgroundColor: activity.tint,
              child: Text(
                '$number',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w800,
                  color: activity.accent,
                ),
              ),
            )
          else
            Padding(
              padding: const EdgeInsets.only(top: 8),
              child: Icon(Icons.circle, size: 8, color: activity.accent),
            ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (title.isNotEmpty)
                  Text(
                    title,
                    style: text.bodyLarge?.copyWith(
                      fontWeight: FontWeight.w800,
                      color: AppColors.navy,
                    ),
                  ),
                Text(body, style: text.bodyLarge),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Saves the answer on this device as it is entered.
class _QuestionField extends StatefulWidget {
  const _QuestionField(
    this.question, {
    required this.answerKey,
    required this.tint,
  });

  final Question question;
  final String answerKey;
  final Color tint;

  @override
  State<_QuestionField> createState() => _QuestionFieldState();
}

class _QuestionFieldState extends State<_QuestionField> {
  static const _separator = '\n';

  late final AppState _state = AppScope.read(context);
  late final bool _picks = widget.question.options.isNotEmpty;

  /// Where typed text goes. Picks keep the "other" text separately.
  late final String _textKey = _picks
      ? '${widget.answerKey}.other'
      : widget.answerKey;
  late final _text = TextEditingController(text: _state.answers[_textKey]);
  late final Set<String> _picked = {
    if (_picks) ...?_state.answers[widget.answerKey]?.split(_separator),
  };

  @override
  void dispose() {
    _text.dispose();
    super.dispose();
  }

  void _pick(String option, bool selected) {
    setState(() {
      if (!widget.question.multiple) _picked.clear();
      selected ? _picked.add(option) : _picked.remove(option);
    });
    _state.setAnswer(widget.answerKey, _picked.join(_separator));
  }

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final question = widget.question;
    return Padding(
      padding: const EdgeInsets.only(top: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            question.text,
            style: text.bodyLarge?.copyWith(
              fontWeight: FontWeight.w700,
              color: AppColors.navy,
            ),
          ),
          const SizedBox(height: 8),
          if (question.multiple)
            for (final option in question.options)
              CheckboxListTile(
                title: Text(option, style: text.bodyLarge),
                value: _picked.contains(option),
                controlAffinity: ListTileControlAffinity.leading,
                contentPadding: EdgeInsets.zero,
                onChanged: (selected) => _pick(option, selected!),
              )
          else if (_picks)
            Wrap(
              spacing: 8,
              children: [
                for (final option in question.options)
                  FilterChip(
                    label: Text(option, softWrap: true, maxLines: 3),
                    selected: _picked.contains(option),
                    selectedColor: widget.tint,
                    onSelected: (selected) => _pick(option, selected),
                  ),
              ],
            ),
          if (!_picks || _picked.contains(otherOption))
            TextField(
              controller: _text,
              minLines: 2,
              maxLines: null,
              textCapitalization: TextCapitalization.sentences,
              decoration: InputDecoration(hintText: 'Isulat ang iyong sagot'),
              onChanged: (value) => _state.setAnswer(_textKey, value),
            ),
        ],
      ),
    );
  }
}
