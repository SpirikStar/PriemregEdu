import 'package:material_ui/material_ui.dart';
import 'package:mobile/theme/app_colors.dart';
import 'package:mobile/theme/app_theme.dart';
import 'package:mobile/widgets/bottom_nav_bar.dart';
import 'package:mobile/widgets/schedule_calendar.dart';
import 'package:mobile/widgets/top_app_bar.dart';

class HomeShell extends StatefulWidget {
  const HomeShell({
    super.key,
    this.onThemeToggle,
  });

  final VoidCallback? onThemeToggle;

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  var _currentTab = AppTab.schedule;

  var _visableMout = DateTime(2026, 11); // TODO - атовматизировать
  var _selectedDay = DateTime(2026, 11, 29); // TODO - атовматизировать

  void _shftMouth(int delta) { 
    setState(() {
      _visableMout = DateTime(_visableMout.year, _visableMout.month + 1);
    });
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion(
      value: AppTheme.systemUi(Theme.brightnessOf(context)),
      child: Scaffold(
        backgroundColor: context.colors.background,
        body: Column(
          children: [
            SafeArea(
              bottom: false,
              child: Column(
                children: [
                  TopAppBar(onThemeToggle: widget.onThemeToggle),
                  if (_currentTab == AppTab.schedule)
                  ScheduleCalendar(mouth: _visableMout, selectedDay: _selectedDay, onPreviousMouth: () => _shftMouth(-1), onNextMouth: () => _shftMouth(1), onDaySelected: (day) {
                    setState(() {
                      _selectedDay = day;
                      _visableMout = DateTime(day.year, day.month);
                    });
                  })
                ],
              ),
            ),
            const Expanded(child: SizedBox.expand()),
            BottomNavBar(
              currentTab: _currentTab,
              onTabSelected: (tab) => setState(() => _currentTab = tab),
            ),
          ],
        ),
      ),
    );
  }
}
