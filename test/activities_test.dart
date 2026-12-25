import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mindful/data/app_state.dart';
import 'package:mindful/data/content.dart';
import 'package:mindful/screens/activities_screen.dart';
import 'package:mindful/theme.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'helpers.dart';

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  testWidgets('answers are kept and shown again', (tester) async {
    usePhone(tester, const Size(411, 914));
    final state = await loadState();
    await state.finishSetup(name: 'Ella');
    Future<void> open(AppState state) async {
      await launch(tester, state);
      await tester.tap(find.text('Activities'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Breathing Exercise'));
      await tester.pumpAndSettle();
      await scrollTo(tester, find.text('Iba pa'));
      await tester.pumpAndSettle();
    }

    await open(state);
    await tester.tap(find.text('Kalmado'));
    await tester.tap(find.text('Iba pa'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'Masaya');
    expect(state.answers, {
      'breathing.feeling': 'Iba pa',
      'breathing.feeling.other': 'Masaya',
    });

    await tester.pumpWidget(const SizedBox());
    await open(await loadState());
    expect(find.text('Masaya'), findsOneWidget);
  });

  testWidgets('week 3 keeps every ticked box', (tester) async {
    usePhone(tester, const Size(411, 914));
    final activity = weeklyActivities[2];
    expect(activity.id, 'stress_management');
    const money = 'Problema sa pera o gastusin';
    const home = 'Mga responsibilidad sa bahay';
    Finder box(String option) => find.widgetWithText(CheckboxListTile, option);
    Future<void> open(AppState state) async {
      await tester.pumpWidget(
        AppScope(
          state: state,
          child: MaterialApp(
            theme: buildAppTheme(),
            home: ActivityScreen(activity),
          ),
        ),
      );
      await tester.pumpAndSettle();
      await scrollTo(tester, box(money));
      await tester.pumpAndSettle();
    }

    final state = await loadState();
    await open(state);
    await tester.tap(box(money));
    await tester.tap(box(home));
    await tester.pumpAndSettle();
    expect(state.answers, {'stress_management.causes': '$money\n$home'});

    await tester.pumpWidget(const SizedBox());
    await open(await loadState());
    expect(tester.widget<CheckboxListTile>(box(money)).value, isTrue);
    expect(tester.widget<CheckboxListTile>(box(home)).value, isTrue);
  });

  for (final (size, scale) in [
    (const Size(320, 568), 1.0),
    (const Size(360, 740), 1.6),
  ]) {
    testWidgets('every activity fits $size at text scale $scale', (
      tester,
    ) async {
      usePhone(tester, size, textScale: scale);
      final state = await loadState();
      for (final activity in [
        ...weeklyActivities,
        mindfulnessPlan,
        ...moreActivities,
      ]) {
        await tester.pumpWidget(
          AppScope(
            key: ValueKey(activity.id),
            state: state,
            child: MaterialApp(
              theme: buildAppTheme(),
              home: ActivityScreen(activity),
            ),
          ),
        );
        await tester.pumpAndSettle();
        for (final section in activity.sections.where((s) => s.collapsed)) {
          final heading = find.text(section.heading);
          await scrollTo(tester, heading);
          await tester.pumpAndSettle();
          await tester.tap(heading);
          await tester.pumpAndSettle();
        }
        await scrollTo(tester, find.text("I've finished"));
      }
    });
  }

  test('question ids are unique within each activity', () {
    for (final a in [...weeklyActivities, mindfulnessPlan]) {
      final ids = [
        for (final s in a.sections)
          for (final q in s.questions) q.id,
      ];
      expect(ids.toSet().length, ids.length, reason: a.id);
    }
  });
}
