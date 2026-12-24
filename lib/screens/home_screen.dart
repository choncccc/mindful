import 'package:flutter/material.dart';

import '../data/app_state.dart';
import '../theme.dart';
import '../widgets/common.dart';
import '../widgets/motion.dart';
import 'home_shell.dart';
import 'reminders_screen.dart';

String greetingFor(int hour) => switch (hour) {
  >= 5 && < 12 => 'Good morning,',
  >= 12 && < 18 => 'Good afternoon,',
  _ => 'Good evening,',
};

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key, required this.onOpenTab});

  final ValueChanged<AppTab> onOpenTab;

  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);
    final text = Theme.of(context).textTheme;
    void openReminders() => Navigator.of(
      context,
    ).push(MaterialPageRoute<void>(builder: (_) => const RemindersScreen()));

    return SafeArea(
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 560),
          child: StaggeredList(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
            children: [
              Row(
                children: [
                  const SizedBox(width: 24),
                  const Art('logo', width: 66),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Mindful Mom,\nMindful Baby',
                      style: text.titleLarge,
                    ),
                  ),
                  IconButton(
                    onPressed: openReminders,
                    tooltip: 'Reminders',
                    iconSize: 30,
                    color: AppColors.teal,
                    icon: const Icon(Icons.notifications_none_rounded),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          greetingFor(DateTime.now().hour),
                          style: text.titleLarge,
                        ),
                        Text(
                          state.name,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: text.headlineMedium,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          "You're doing something amazing for you and your "
                          'baby.',
                          style: text.bodyMedium,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  const Floating(child: Art('mom_home', width: 158)),
                ],
              ),
              const SizedBox(height: 18),
              _pair(
                _Tile(
                  icon: Icons.spa_rounded,
                  title: 'Mindfulness Activities',
                  body:
                      'Practice guided mindfulness, breathing, and '
                      'relaxation exercises.',
                  color: const Color(0xFFE0F6EA),
                  accent: const Color(0xFF239C8B),
                  onTap: () => onOpenTab(AppTab.activities),
                ),
                _Tile(
                  icon: Icons.bar_chart_rounded,
                  title: 'Progress',
                  body:
                      'Track your mindfulness practice, mood, and well-being.',
                  color: const Color(0xFFE8DEFC),
                  accent: const Color(0xFF7E55D3),
                  onTap: () => onOpenTab(AppTab.progress),
                ),
              ),
              const SizedBox(height: 12),
              _pair(
                _Tile(
                  icon: Icons.notifications_rounded,
                  title: 'Reminders',
                  body:
                      'Stay on track with mindfulness, appointments, and '
                      'self-care.',
                  color: const Color(0xFFFFDBEA),
                  accent: const Color(0xFFF9649A),
                  textColor: const Color(0xFF85003F),
                  onTap: openReminders,
                ),
                _Tile(
                  icon: Icons.menu_book_rounded,
                  title: 'Learn',
                  body:
                      'Explore pregnancy, mental health, mindfulness, and '
                      'support resources.',
                  color: const Color(0xFFFFF1C7),
                  accent: const Color(0xFFF5AE12),
                  textColor: const Color(0xFF85003F),
                  onTap: () => onOpenTab(AppTab.learn),
                ),
              ),
              const SizedBox(height: 12),
              SoftCard(
                color: const Color(0xFFDFF3FB),
                borderColor: const Color(0xFFA9E2F0),
                onTap: () => onOpenTab(AppTab.profile),
                child: Row(
                  children: [
                    ProfileAvatar(path: state.photoPath, radius: 22),
                    const SizedBox(width: 14),
                    Expanded(child: Text('Profile', style: text.titleLarge)),
                    const Icon(
                      Icons.chevron_right_rounded,
                      color: AppColors.navy,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _pair(Widget a, Widget b) => IntrinsicHeight(
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Expanded(child: a),
        const SizedBox(width: 12),
        Expanded(child: b),
      ],
    ),
  );
}

class _Tile extends StatelessWidget {
  const _Tile({
    required this.icon,
    required this.title,
    required this.body,
    required this.color,
    required this.accent,
    this.textColor = AppColors.teal,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String body;
  final Color color;
  final Color accent;
  final Color textColor;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return SoftCard(
      color: color,
      borderColor: accent.withValues(alpha: .35),
      onTap: onTap,
      child: Column(
        children: [
          Icon(icon, size: 54, color: accent),
          const SizedBox(height: 4),
          Text(
            title,
            textAlign: TextAlign.center,
            style: text.titleMedium?.copyWith(color: textColor),
          ),
          const SizedBox(height: 6),
          Text(
            body,
            textAlign: TextAlign.center,
            style: text.bodySmall?.copyWith(color: textColor),
          ),
        ],
      ),
    );
  }
}
