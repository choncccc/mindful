import 'package:flutter/material.dart';

import '../data/app_state.dart';
import '../data/content.dart';
import '../theme.dart';
import '../widgets/common.dart';
import '../widgets/motion.dart';
import 'activities_screen.dart';
import 'home_screen.dart';
import 'learn_screen.dart';
import 'profile_screen.dart';
import 'progress_screen.dart';

enum AppTab {
  home('Home', Icons.home_rounded),
  activities('Activities', Icons.spa_rounded),
  progress('Progress', Icons.bar_chart_rounded),
  learn('Learn', Icons.menu_book_rounded),
  profile('Profile', Icons.person_rounded);

  const AppTab(this.label, this.icon);
  final String label;
  final IconData icon;
}

class HomeShell extends StatefulWidget {
  const HomeShell({super.key});

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> with WidgetsBindingObserver {
  AppTab _tab = AppTab.home;

  /// The last week the user was asked about, so closing the prompt is
  /// respected until the app is next started.
  int? _askedWeek;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    WidgetsBinding.instance.addPostFrameCallback((_) => _askForChoice());
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state != AppLifecycleState.resumed) return;
    setState(() {}); // A new week may have begun while in the background.
    _askForChoice();
  }

  void _askForChoice() {
    // Do not interrupt an activity or another open screen.
    if (!mounted || ModalRoute.of(context)?.isCurrent != true) return;
    final state = AppScope.read(context);
    final week = state.currentWeek;
    if (week < firstChoiceWeek ||
        week == _askedWeek ||
        state.weeklyChoices.containsKey(week)) {
      return;
    }
    _askedWeek = week;
    showWeeklyChoice(context);
  }

  void _open(AppTab tab) => setState(() => _tab = tab);
  void _goHome() => _open(AppTab.home);

  @override
  Widget build(BuildContext context) => PopScope(
    canPop: _tab == AppTab.home,
    onPopInvokedWithResult: (didPop, _) {
      if (!didPop) _goHome();
    },
    child: Backdrop(
      quiet: true,
      child: Scaffold(
        body: AnimatedSwitcher(
          duration: const Duration(milliseconds: 260),
          transitionBuilder: fadeThrough,
          layoutBuilder: (current, previous) => Stack(
            fit: StackFit.expand,
            children: [
              for (final old in previous) IgnorePointer(child: old),
              ?current,
            ],
          ),
          child: KeyedSubtree(
            key: ValueKey(_tab),
            child: switch (_tab) {
              AppTab.home => HomeScreen(onOpenTab: _open),
              AppTab.activities => ActivitiesScreen(onBack: _goHome),
              AppTab.progress => ProgressScreen(onBack: _goHome),
              AppTab.learn => LearnScreen(onBack: _goHome),
              AppTab.profile => ProfileScreen(onBack: _goHome),
            },
          ),
        ),
        bottomNavigationBar: _NavBar(current: _tab, onSelect: _open),
      ),
    ),
  );
}

class _NavBar extends StatelessWidget {
  const _NavBar({required this.current, required this.onSelect});

  final AppTab current;
  final ValueChanged<AppTab> onSelect;

  static const _duration = Duration(milliseconds: 320);

  @override
  Widget build(BuildContext context) => SafeArea(
    top: false,
    minimum: const EdgeInsets.only(bottom: 10),
    child: Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Material(
        color: Colors.white,
        elevation: 3,
        shadowColor: const Color(0x55005B66),
        borderRadius: BorderRadius.circular(34),
        clipBehavior: Clip.antiAlias,
        child: Stack(
          children: [
            Row(
              children: [
                for (final tab in AppTab.values)
                  Expanded(
                    child: Semantics(
                      selected: tab == current,
                      button: true,
                      child: InkWell(
                        onTap: () => onSelect(tab),
                        child: Padding(
                          padding: const EdgeInsets.fromLTRB(0, 9, 0, 15),
                          child: _item(tab, tab == current),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
            Positioned(
              left: 0,
              right: 0,
              bottom: 9,
              child: AnimatedAlign(
                duration: _duration,
                curve: Curves.easeInOutCubic,
                alignment: AlignmentDirectional(
                  2 * current.index / (AppTab.values.length - 1) - 1,
                  0,
                ),
                child: FractionallySizedBox(
                  widthFactor: 1 / AppTab.values.length,
                  child: Center(
                    child: Container(
                      width: 30,
                      height: 3,
                      decoration: BoxDecoration(
                        color: AppColors.navy,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    ),
  );

  Widget _item(AppTab tab, bool selected) {
    final color = selected ? AppColors.navy : const Color(0xFF167F88);
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        AnimatedScale(
          scale: selected ? 1.12 : 1,
          duration: _duration,
          curve: Curves.easeOutBack,
          child: Icon(tab.icon, color: color, size: 27),
        ),
        FittedBox(
          child: Text(
            tab.label,
            style: TextStyle(
              fontSize: 12,
              color: color,
              fontWeight: selected ? FontWeight.w800 : FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }
}
