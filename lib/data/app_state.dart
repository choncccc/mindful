import 'dart:convert';
import 'dart:io';

import 'package:flutter/widgets.dart';
import 'package:path_provider/path_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

enum Mood {
  great('Great', Color(0xFFA9E8C8)),
  good('Good', Color(0xFFFFE28F)),
  okay('Okay', Color(0xFFF8C6EC)),
  low('Low', Color(0xFFDCC2F2)),
  veryLow('Very low', Color(0xFFFFB8AC));

  const Mood(this.label, this.color);
  final String label;
  final Color color;
}

class ReminderSetting {
  const ReminderSetting({required this.enabled, required this.minutes});

  final bool enabled;

  /// Minutes after midnight.
  final int minutes;
}

const defaultReminders = {
  'practice': ReminderSetting(enabled: false, minutes: 9 * 60),
  'medication': ReminderSetting(enabled: false, minutes: 10 * 60),
  'motivation': ReminderSetting(enabled: false, minutes: 8 * 60),
};

/// Everything the app remembers. It is stored only on this device.
class AppState extends ChangeNotifier {
  AppState(this._prefs) {
    final raw = _prefs.getString(_key);
    if (raw != null) _restore(jsonDecode(raw) as Map<String, dynamic>);
  }

  static const _key = 'app_state_v1';
  static const programWeeks = 8;

  final SharedPreferences _prefs;

  String name = '';
  String? photoPath;
  DateTime? dueDate;
  DateTime? startedOn;
  final Map<String, Mood> moods = {};
  final Map<String, Set<String>> activities = {};
  final Set<String> articlesRead = {};

  /// Written answers and picks from the activities, by question.
  final Map<String, String> answers = {};

  /// Activity id picked for each program week that lets the user choose.
  final Map<int, String> weeklyChoices = {};
  final Map<String, ReminderSetting> reminders = {...defaultReminders};

  bool get isSetUp => startedOn != null && name.isNotEmpty;

  static String dayKey(DateTime d) =>
      '${d.year}-${d.month.toString().padLeft(2, '0')}-'
      '${d.day.toString().padLeft(2, '0')}';

  /// Calendar days between two dates, unaffected by clock changes.
  static int daysBetween(DateTime from, DateTime to) => DateTime.utc(
    to.year,
    to.month,
    to.day,
  ).difference(DateTime.utc(from.year, from.month, from.day)).inDays;

  Mood? get todayMood => moods[dayKey(DateTime.now())];

  Set<String> get todayActivities =>
      activities[dayKey(DateTime.now())] ?? const {};

  /// The program week today falls in. It keeps counting after week 8.
  int get currentWeek {
    final start = startedOn;
    if (start == null) return 1;
    final days = daysBetween(start, DateTime.now());
    return days < 0 ? 1 : days ~/ 7 + 1;
  }

  /// Program weeks (1 to 8) with at least one finished activity.
  Set<int> get completedWeeks {
    final start = startedOn;
    if (start == null) return const {};
    return {
      for (final day in activities.keys)
        daysBetween(start, DateTime.parse(day)) ~/ 7 + 1,
    }.where((w) => w >= 1 && w <= programWeeks).toSet();
  }

  /// Weeks pregnant, counted back from a 40-week due date.
  int? get pregnancyWeek {
    final due = dueDate;
    if (due == null) return null;
    return ((280 - daysBetween(DateTime.now(), due)) ~/ 7).clamp(0, 42);
  }

  String? get trimester {
    final week = pregnancyWeek;
    if (week == null) return null;
    if (week < 14) return 'First trimester';
    if (week < 28) return 'Second trimester';
    return 'Third trimester';
  }

  Future<void> finishSetup({required String name, String? pickedPhoto}) async {
    this.name = name.trim();
    if (pickedPhoto != null) photoPath = await _keepPhoto(pickedPhoto);
    startedOn = DateTime.now();
    await _save();
  }

  Future<void> setName(String value) {
    name = value.trim();
    return _save();
  }

  /// Copies [pickedPath] into app storage, or removes the photo when null.
  Future<void> setPhoto(String? pickedPath) async {
    final old = photoPath;
    photoPath = pickedPath == null ? null : await _keepPhoto(pickedPath);
    await _save();
    if (old != null) {
      final file = File(old);
      if (await file.exists()) await file.delete();
    }
  }

  Future<void> setDueDate(DateTime value) {
    dueDate = value;
    return _save();
  }

  Future<void> setTodayMood(Mood mood) {
    moods[dayKey(DateTime.now())] = mood;
    return _save();
  }

  Future<void> completeActivity(String id) {
    activities.putIfAbsent(dayKey(DateTime.now()), () => {}).add(id);
    return _save();
  }

  Future<void> chooseActivity(int week, String id) {
    weeklyChoices[week] = id;
    return _save();
  }

  /// Does not notify: it runs on every key press, and only the field that is
  /// being edited shows the answer.
  Future<void> setAnswer(String key, String value) {
    value.isEmpty ? answers.remove(key) : answers[key] = value;
    return _persist();
  }

  Future<void> markArticleRead(String id) async {
    if (articlesRead.add(id)) await _save();
  }

  Future<void> setReminder(String id, ReminderSetting value) {
    reminders[id] = value;
    return _save();
  }

  // The picker returns a cache file that Android may delete, so keep a copy.
  Future<String> _keepPhoto(String source) async {
    final dir = await getApplicationDocumentsDirectory();
    final stamp = DateTime.now().millisecondsSinceEpoch;
    final copy = await File(source).copy('${dir.path}/profile_$stamp.jpg');
    return copy.path;
  }

  Future<void> _save() {
    notifyListeners();
    return _persist();
  }

  Future<void> _persist() async {
    await _prefs.setString(
      _key,
      jsonEncode({
        'name': name,
        'photo': photoPath,
        'due': dueDate?.toIso8601String(),
        'started': startedOn?.toIso8601String(),
        'moods': moods.map((k, v) => MapEntry(k, v.name)),
        'activities': activities.map((k, v) => MapEntry(k, v.toList())),
        'read': articlesRead.toList(),
        'answers': answers,
        'choices': weeklyChoices.map((k, v) => MapEntry('$k', v)),
        'reminders': reminders.map(
          (k, v) => MapEntry(k, {'on': v.enabled, 'at': v.minutes}),
        ),
      }),
    );
  }

  void _restore(Map<String, dynamic> json) {
    DateTime? date(String key) =>
        json[key] == null ? null : DateTime.parse(json[key] as String);

    name = json['name'] as String;
    photoPath = json['photo'] as String?;
    dueDate = date('due');
    startedOn = date('started');
    (json['moods'] as Map<String, dynamic>).forEach(
      (k, v) => moods[k] = Mood.values.byName(v as String),
    );
    (json['activities'] as Map<String, dynamic>).forEach(
      (k, v) => activities[k] = {...(v as List).cast<String>()},
    );
    articlesRead.addAll((json['read'] as List).cast<String>());
    // These two are missing in data saved by earlier versions.
    answers.addAll(
      (json['answers'] as Map<String, dynamic>? ?? const {}).cast(),
    );
    (json['choices'] as Map<String, dynamic>? ?? const {}).forEach(
      (k, v) => weeklyChoices[int.parse(k)] = v as String,
    );
    (json['reminders'] as Map<String, dynamic>).forEach(
      (k, v) => reminders[k] = ReminderSetting(
        enabled: v['on'] as bool,
        minutes: v['at'] as int,
      ),
    );
  }
}

class AppScope extends InheritedNotifier<AppState> {
  const AppScope({super.key, required AppState state, required super.child})
    : super(notifier: state);

  static AppState of(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<AppScope>()!.notifier!;

  /// For callbacks and initState, where rebuilding is not wanted.
  static AppState read(BuildContext context) =>
      context.getInheritedWidgetOfExactType<AppScope>()!.notifier!;
}
