import 'package:flutter/material.dart';

import 'weekly_activities.dart';

export 'weekly_activities.dart';

/// Draft wording. A maternal health professional should review it before the
/// app is given to patients.
class Activity {
  const Activity(
    this.id,
    this.title,
    this.subtitle,
    this.icon,
    this.accent,
    this.tint,
    this.card,
    this.sections,
  );

  final String id;
  final String title;
  final String subtitle;
  final IconData icon;
  final Color accent;
  final Color tint;
  final Color card;
  final List<Section> sections;
}

/// One card on an activity's page.
class Section {
  const Section(
    this.heading, {
    this.label,
    this.body,
    this.points = const [],
    this.numbered = false,
    this.songs = const [],
    this.questions = const [],
    this.breathingGuide = false,
    this.collapsed = false,
  });

  /// May be empty, unless [collapsed].
  final String heading;

  /// Small text above the heading.
  final String? label;
  final String? body;

  /// A title, which may be empty, and its text.
  final List<(String, String)> points;
  final bool numbered;
  final List<Song> songs;
  final List<Question> questions;
  final bool breathingGuide;

  /// Shows only the heading until tapped.
  final bool collapsed;
}

class Song {
  const Song(this.title, this.artist, this.file);

  final String title;
  final String artist;

  /// Name of the file in assets/music.
  final String file;
}

/// Asks for a written answer, or for a pick when there are [options].
class Question {
  const Question(
    this.id,
    this.text, {
    this.options = const [],
    this.multiple = false,
  });

  /// Unique within the activity. Saved answers use it, so do not change it.
  final String id;
  final String text;
  final List<String> options;

  /// Shows checkboxes, so that more than one option can be picked.
  final bool multiple;
}

/// The option that also asks for a written answer.
const otherOption = 'Iba pa';

/// From this week on, the user picks one of [weeklyActivities] every week.
const firstChoiceWeek = 8;
const choiceWeekTitle = 'Maintaining Mindfulness';

String weekTitle(int week) =>
    week < firstChoiceWeek ? weeklyActivities[week - 1].title : choiceWeekTitle;

/// Extra practices that do not belong to a program week.
const moreActivities = [
  Activity(
    'introduction',
    'Introduction',
    'Learn about mindfulness and its benefits during pregnancy.',
    Icons.spa_rounded,
    Color(0xFF2A9D93),
    Color(0xFFD5F2EC),
    Color(0xFFF1FEFB),
    [
      Section(
        '',
        numbered: true,
        points: [
          (
            '',
            'Mindfulness means noticing the present moment with kindness, without '
                'judging it.',
          ),
          (
            '',
            'There is no right way to feel. If your mind wanders, gently bring it '
                'back.',
          ),
          ('', 'A few minutes a day is a good place to start.'),
        ],
      ),
    ],
  ),
  Activity(
    'guided',
    'Guided Session',
    'Audio • 5–10 min',
    Icons.headphones_rounded,
    Color(0xFF6B45BF),
    Color(0xFFE3D8FB),
    Color(0xFFF7F3FF),
    [
      Section(
        '',
        numbered: true,
        points: [
          ('', 'Find a quiet place and sit or lie in a comfortable position.'),
          ('', 'Notice the sounds around you, near and far.'),
          ('', 'Bring your attention to your breath, then to your baby.'),
          ('', 'When you are ready, slowly return to the room.'),
        ],
      ),
    ],
  ),
  Activity(
    'pause',
    'Pause / Resume',
    'Take a mindful break.',
    Icons.pause_rounded,
    Color(0xFF0B5C9C),
    Color(0xFFCFE5FC),
    Color(0xFFF0F8FF),
    [
      Section(
        '',
        numbered: true,
        points: [
          ('', 'Stop what you are doing for a moment.'),
          ('', 'Take one slow, comfortable breath.'),
          ('', 'Notice how you feel right now.'),
          ('', 'Carry on when you are ready.'),
        ],
      ),
    ],
  ),
  Activity(
    'gratitude',
    'Gratitude Practice',
    'Focus on the good.',
    Icons.favorite_border_rounded,
    Color(0xFFD3264F),
    Color(0xFFFFD5D2),
    Color(0xFFFFF0EE),
    [
      Section(
        '',
        numbered: true,
        points: [
          ('', 'Think of one small thing that went well today.'),
          ('', 'Think of someone who has supported you.'),
          ('', 'Think of one thing you appreciate about yourself.'),
        ],
      ),
    ],
  ),
  Activity(
    'visualization',
    'Visualization',
    'Imagine a positive tomorrow.',
    Icons.eco_rounded,
    Color(0xFF239C7C),
    Color(0xFFD3F0E2),
    Color(0xFFEFFBF5),
    [
      Section(
        '',
        numbered: true,
        points: [
          ('', 'Close your eyes and picture a place where you feel safe.'),
          ('', 'Notice its colors, sounds and scents.'),
          ('', 'Imagine yourself there with your baby, calm and cared for.'),
        ],
      ),
    ],
  ),
];

class Article {
  const Article(
    this.id,
    this.title,
    this.subtitle,
    this.icon,
    this.accent,
    this.tint,
    this.sections,
  );

  final String id;
  final String title;
  final String subtitle;
  final IconData icon;
  final Color accent;
  final Color tint;
  final List<(String, String)> sections;
}

const articles = [
  Article(
    'anxiety',
    'Understanding Anxiety & Depression',
    'Signs • Support • Coping',
    Icons.psychology_outlined,
    Color(0xFF38357A),
    Color(0xFFFFCDE8),
    [
      (
        'Signs',
        'Many women feel anxious or low during pregnancy. Signs can include '
            'constant worry, sadness, trouble sleeping, or losing interest in '
            'things you usually enjoy.',
      ),
      (
        'Support',
        'It is not your fault and you are not alone. If these feelings last '
            'two weeks or more, or make daily life hard, talk to your midwife '
            'or doctor.',
      ),
      (
        'Coping',
        'Rest when you can, talk with someone you trust, and try a short '
            'mindfulness activity. These can help alongside professional care, '
            'but do not replace it.',
      ),
    ],
  ),
  Article(
    'benefits',
    'Benefits of Mindfulness',
    'For you and your baby',
    Icons.local_florist_outlined,
    Color(0xFF8C1763),
    Color(0xFFFFCDE8),
    [
      (
        'For you',
        'Mindfulness may help ease stress and worry, and give you tools to '
            'use on difficult days.',
      ),
      (
        'For your baby',
        'Quiet moments can also be a time to notice and connect with your '
            'baby.',
      ),
    ],
  ),
  Article(
    'tips',
    'Pregnancy Tips',
    'Health • Wellness • Daily Life',
    Icons.pregnant_woman_rounded,
    Color(0xFF8C1763),
    Color(0xFFFFCDE8),
    [
      (
        'Health',
        'Go to all your antenatal checkups, and ask your provider before '
            'taking any medicine or supplement.',
      ),
      (
        'Wellness',
        'Eat regular, varied meals, drink enough water, and rest when your '
            'body asks for it.',
      ),
      ('Daily life', 'Accept help with chores. Small breaks count.'),
    ],
  ),
  Article(
    'seek_help',
    'When to Seek Help',
    'Support is available',
    Icons.volunteer_activism_outlined,
    Color(0xFF38357A),
    Color(0xFFE6D5FC),
    [
      (
        'Get help now',
        'If you have thoughts of harming yourself or your baby, or you feel '
            'unsafe, call 911 or go to the nearest hospital. You can also call '
            'the NCMH Crisis Hotline at 1553 or 0917-899-8727.',
      ),
      (
        'Urgent pregnancy signs',
        'Go to a hospital or contact your provider right away for vaginal '
            'bleeding, severe headache or blurred vision, severe belly pain, '
            'fever, leaking fluid, fits, trouble breathing, or if your baby is '
            'moving less than usual.',
      ),
      (
        'Talk to your provider',
        'Reach out if you feel sad, anxious or hopeless most days, or cannot '
            'sleep or eat well.',
      ),
    ],
  ),
  Article(
    'resources',
    'Resources & Support',
    'Helplines • Books • Useful Links',
    Icons.groups_outlined,
    Color(0xFF38357A),
    Color(0xFFD9C6FA),
    [
      ('Emergency', '911'),
      ('NCMH Crisis Hotline (Philippines)', '1553\n0917-899-8727'),
      (
        'Near you',
        'Your barangay health center, midwife or OB-GYN can listen and refer '
            'you to mental health care.',
      ),
    ],
  ),
];
