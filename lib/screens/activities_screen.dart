import 'package:flutter/material.dart';

import '../data/app_state.dart';
import '../data/content.dart';
import '../widgets/common.dart';
import '../widgets/motion.dart';

class ActivitiesScreen extends StatelessWidget {
  const ActivitiesScreen({super.key, required this.onBack});

  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) {
    final done = AppScope.of(context).todayActivities;
    void open(Activity activity) => Navigator.of(
      context,
    ).push(MaterialPageRoute<void>(builder: (_) => ActivityScreen(activity)));

    return PageBody(
      title: 'Mindfulness Activities',
      subtitle: 'Choose an activity that feels right for you.',
      onBack: onBack,
      children: [
        for (final a in activities)
          ListCard(
            icon: a.icon,
            iconColor: a.accent,
            tint: a.tint,
            color: a.card,
            title: a.title,
            subtitle: a.subtitle,
            done: done.contains(a.id),
            heroTag: 'activity-${a.id}',
            onTap: () => open(a),
          ),
        const SizedBox(height: 8),
        Center(
          child: FilledButton.icon(
            onPressed: () => open(
              activities.firstWhere(
                (a) => !done.contains(a.id),
                orElse: () => activities.first,
              ),
            ),
            icon: const Icon(Icons.play_arrow_rounded),
            label: const Text('Start Activity'),
          ),
        ),
      ],
    );
  }
}

class ActivityScreen extends StatelessWidget {
  const ActivityScreen(this.activity, {super.key});

  final Activity activity;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final icon = RoundIcon(
      icon: activity.icon,
      color: activity.accent,
      tint: activity.tint,
      size: 124,
      heroTag: 'activity-${activity.id}',
    );
    return SubPage(
      title: activity.title,
      subtitle: activity.subtitle,
      children: [
        Center(
          child: activity.id == 'breathing'
              ? BreathingGuide(color: activity.accent, child: icon)
              : icon,
        ),
        const SizedBox(height: 22),
        SoftCard(
          padding: const EdgeInsets.all(18),
          child: Column(
            children: [
              for (final (i, step) in activity.steps.indexed)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CircleAvatar(
                        radius: 13,
                        backgroundColor: activity.tint,
                        child: Text(
                          '${i + 1}',
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w800,
                            color: activity.accent,
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(child: Text(step, style: text.bodyLarge)),
                    ],
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(height: 22),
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
