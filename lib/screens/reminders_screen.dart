import 'package:flutter/material.dart';

import '../data/app_state.dart';
import '../theme.dart';
import '../widgets/common.dart';

class RemindersScreen extends StatelessWidget {
  const RemindersScreen({super.key});

  @override
  Widget build(BuildContext context) => const SubPage(
    title: 'Reminders',
    subtitle: 'Stay on track with your well-being.',
    children: [
      // Remove this once notifications are scheduled.
      SoftCard(
        color: Color(0xFFFFF1C7),
        child: Row(
          children: [
            Icon(Icons.info_outline_rounded, color: AppColors.navy),
            SizedBox(width: 12),
            Expanded(
              child: Text(
                'Your choices are saved, but this version does not send '
                'notifications yet.',
              ),
            ),
          ],
        ),
      ),
      SizedBox(height: 14),
      _ReminderCard(
        id: 'practice',
        icon: Icons.calendar_month_outlined,
        tint: Color(0xFFF3D6F5),
        title: 'Daily Practice Reminder',
        body: 'Take a mindfulness activity today.',
      ),
      _ReminderCard(
        id: 'medication',
        icon: Icons.medication_outlined,
        tint: Color(0xFFE4D8FA),
        title: 'Medication / ANC Appointment Reminder',
        body: 'Keep up with your appointments and medication.',
      ),
      _ReminderCard(
        id: 'motivation',
        icon: Icons.favorite_border_rounded,
        tint: Color(0xFFFFD3E8),
        title: 'Motivational Messages',
        body: '"You\'re doing your best, and that is enough."',
      ),
    ],
  );
}

class _ReminderCard extends StatelessWidget {
  const _ReminderCard({
    required this.id,
    required this.icon,
    required this.tint,
    required this.title,
    required this.body,
  });

  final String id;
  final IconData icon;
  final Color tint;
  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);
    final text = Theme.of(context).textTheme;
    final setting = state.reminders[id]!;
    final time = TimeOfDay(
      hour: setting.minutes ~/ 60,
      minute: setting.minutes % 60,
    );

    Future<void> changeTime() async {
      final picked = await showTimePicker(context: context, initialTime: time);
      if (picked == null) return;
      await state.setReminder(
        id,
        ReminderSetting(
          enabled: state.reminders[id]!.enabled,
          minutes: picked.hour * 60 + picked.minute,
        ),
      );
    }

    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: SoftCard(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CircleAvatar(
              radius: 27,
              backgroundColor: tint,
              child: Icon(icon, size: 30, color: AppColors.navy),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: text.titleMedium?.copyWith(color: AppColors.navy),
                  ),
                  const SizedBox(height: 4),
                  Text(body, style: text.bodyMedium),
                  Row(
                    children: [
                      Expanded(
                        child: Align(
                          alignment: Alignment.centerLeft,
                          child: TextButton.icon(
                            onPressed: changeTime,
                            style: TextButton.styleFrom(
                              padding: EdgeInsets.zero,
                            ),
                            icon: const Icon(Icons.schedule_rounded, size: 20),
                            label: Text(time.format(context)),
                          ),
                        ),
                      ),
                      Semantics(
                        label: title,
                        child: Switch(
                          value: setting.enabled,
                          activeTrackColor: AppColors.green,
                          onChanged: (on) => state.setReminder(
                            id,
                            ReminderSetting(
                              enabled: on,
                              minutes: setting.minutes,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
