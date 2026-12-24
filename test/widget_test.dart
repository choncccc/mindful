import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mindful/data/app_state.dart';
import 'package:mindful/main.dart';
import 'package:mindful/screens/home_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<AppState> loadState() async =>
    AppState(await SharedPreferences.getInstance());

Future<void> launch(WidgetTester tester, AppState state) async {
  await tester.pumpWidget(MindfulApp(state: state));
  await tester.pump(const Duration(seconds: 3));
  await tester.pumpAndSettle();
}

void usePhone(WidgetTester tester, Size size, {double textScale = 1}) {
  tester.view.devicePixelRatio = 1;
  tester.view.physicalSize = size;
  tester.platformDispatcher.textScaleFactorTestValue = textScale;
  // The floating picture loops, so pumpAndSettle would never return.
  tester.platformDispatcher.accessibilityFeaturesTestValue =
      const FakeAccessibilityFeatures(disableAnimations: true);
  addTearDown(tester.view.reset);
  addTearDown(tester.platformDispatcher.clearAllTestValues);
}

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  testWidgets('first launch asks for a name, then a photo', (tester) async {
    usePhone(tester, const Size(411, 914));
    await launch(tester, await loadState());

    await tester.tap(find.text('Get Started'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();
    expect(find.text('Please enter your name'), findsOneWidget);

    await tester.enterText(find.byType(TextField), '  Ella ');
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();
    expect(find.text('Add a profile photo'), findsOneWidget);
    expect(find.text('Choose from gallery'), findsOneWidget);

    await tester.tap(find.text('Skip for now'));
    await tester.pumpAndSettle();
    expect(find.text('Ella'), findsOneWidget);

    expect((await loadState()).isSetUp, isTrue);
  });

  testWidgets('system back steps through onboarding', (tester) async {
    usePhone(tester, const Size(411, 914));
    await launch(tester, await loadState());
    await tester.tap(find.text('Get Started'));
    await tester.pumpAndSettle();
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(find.text('Get Started'), findsOneWidget);
  });

  testWidgets('finishing an activity shows in progress', (tester) async {
    usePhone(tester, const Size(411, 914));
    final state = await loadState();
    await state.finishSetup(name: 'Ella');
    await launch(tester, state);

    await tester.tap(find.text('Activities'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Breathing Exercise'));
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(find.text("I've finished"), 200);
    await tester.tap(find.text("I've finished"));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Progress'));
    await tester.pumpAndSettle();
    expect(find.text('1 of 8 weeks completed'), findsOneWidget);
  });

  for (final (size, scale) in [
    (const Size(320, 568), 1.0),
    (const Size(360, 740), 1.6),
    (const Size(800, 1280), 1.0),
  ]) {
    testWidgets('every screen fits $size at text scale $scale', (tester) async {
      usePhone(tester, size, textScale: scale);
      final state = await loadState();
      await launch(tester, state);
      Future<void> tap(Finder f) async {
        await tester.ensureVisible(f);
        await tester.pumpAndSettle();
        await tester.tap(f);
        await tester.pumpAndSettle();
      }

      await tap(find.text('Get Started'));
      await tester.enterText(find.byType(TextField), 'Maria Isabella Cristina');
      await tap(find.text('Continue'));
      await tap(find.text('Skip for now'));
      await state.setDueDate(DateTime.now().add(const Duration(days: 100)));

      for (final icon in [
        Icons.spa_rounded,
        Icons.bar_chart_rounded,
        Icons.menu_book_rounded,
        Icons.person_rounded,
      ]) {
        await tap(find.byIcon(icon).last);
        if (icon == Icons.bar_chart_rounded) {
          await tap(find.text('Mood'));
          await tap(find.text('PMS'));
        }
      }
      await tap(find.byIcon(Icons.home_rounded));
      await tap(find.byTooltip('Reminders'));
      expect(find.text('Daily Practice Reminder'), findsOneWidget);
    });
  }

  testWidgets('animations run and finish when they are on', (tester) async {
    usePhone(tester, const Size(360, 740));
    tester.platformDispatcher.accessibilityFeaturesTestValue =
        const FakeAccessibilityFeatures();
    final state = await loadState();
    await state.finishSetup(name: 'Ella');
    Future<void> frames(int ms) async {
      for (var t = 0; t < ms; t += 50) {
        await tester.pump(const Duration(milliseconds: 50));
      }
    }

    await tester.pumpWidget(MindfulApp(state: state));
    await frames(3500);
    expect(find.text('Ella'), findsOneWidget);
    expect(tester.hasRunningAnimations, isTrue);

    for (final tab in ['Progress', 'Activities']) {
      await tester.tap(find.text(tab).last);
      await frames(100); // Switch again before the first switch ends.
    }
    await frames(1200);
    expect(find.text('Your Progress'), findsNothing);

    await tester.tap(find.text('Breathing Exercise'));
    await frames(1500);
    await tester.tap(find.text('Start breathing'));
    await frames(1000);
    expect(find.text('Breathe in'), findsOneWidget);
    await frames(4500);
    expect(find.text('Breathe out'), findsOneWidget);
    expect(find.text('Breathe in'), findsNothing);
    await tester.tap(find.text('Stop'));
    await tester.pumpAndSettle();
    expect(find.text('Follow the circle'), findsOneWidget);
  });

  testWidgets('breathing keeps its pace with animations removed', (
    tester,
  ) async {
    usePhone(tester, const Size(360, 740));
    final state = await loadState();
    await state.finishSetup(name: 'Ella');
    await launch(tester, state);
    await tester.tap(find.text('Activities'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Breathing Exercise'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Start breathing'));
    await tester.pump();
    await tester.pump(const Duration(seconds: 3));
    expect(find.text('Breathe in'), findsOneWidget);
    await tester.pump(const Duration(seconds: 2));
    await tester.pump(const Duration(seconds: 1));
    expect(find.text('Breathe out'), findsOneWidget);
  });

  test('saved data survives a restart', () async {
    final state = await loadState();
    await state.finishSetup(name: 'Ella');
    await state.setTodayMood(Mood.low);
    await state.setDueDate(DateTime(2027, 3, 1));
    await state.setReminder(
      'practice',
      const ReminderSetting(enabled: true, minutes: 450),
    );
    await state.markArticleRead('tips');

    final again = await loadState();
    expect(again.name, 'Ella');
    expect(again.todayMood, Mood.low);
    expect(again.dueDate, DateTime(2027, 3, 1));
    expect(again.reminders['practice']!.minutes, 450);
    expect(again.reminders['practice']!.enabled, isTrue);
    expect(again.articlesRead, {'tips'});
  });

  test('weeks, trimester and greeting', () async {
    final now = DateTime.now();
    final state = await loadState();
    state.startedOn = DateTime(now.year, now.month, now.day - 8);
    state.activities[AppState.dayKey(state.startedOn!)] = {'guided'};
    state.activities[AppState.dayKey(now)] = {'guided'};
    expect(state.completedWeeks, {1, 2});

    state.dueDate = DateTime(now.year, now.month, now.day + 140);
    expect(state.pregnancyWeek, 20);
    expect(state.trimester, 'Second trimester');

    expect(greetingFor(8), 'Good morning,');
    expect(greetingFor(13), 'Good afternoon,');
    expect(greetingFor(2), 'Good evening,');
  });
}
