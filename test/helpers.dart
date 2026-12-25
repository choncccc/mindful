import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mindful/data/app_state.dart';
import 'package:mindful/main.dart';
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

/// Scrolls the page until [finder] is in the middle of the screen. Text fields
/// scroll too, so this names the page's own list.
Future<void> scrollTo(WidgetTester tester, Finder finder) async {
  await tester.scrollUntilVisible(
    finder,
    200,
    scrollable: find.byType(Scrollable).first,
    maxScrolls: 200,
  );
  await Scrollable.ensureVisible(tester.element(finder), alignment: .5);
  await tester.pump();
}
