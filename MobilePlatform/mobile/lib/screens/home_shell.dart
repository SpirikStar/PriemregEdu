import 'package:material_ui/material_ui.dart';
import 'package:mobile/theme/app_colors.dart';
import 'package:mobile/theme/app_theme.dart';
import 'package:mobile/widgets/bottom_nav_bar.dart';
import 'package:mobile/widgets/schedule_calendar.dart';
import 'package:mobile/widgets/schedule_week_list.dart';
import 'package:mobile/widgets/top_app_bar.dart';

class HomeShell extends StatefulWidget {
  const HomeShell({super.key, this.onThemeToggle});

  final VoidCallback? onThemeToggle;

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  static const _dragThreshold = 28.0;

  var _tab = AppTab.schedule;
  late var _selectedDay = DateUtils.dateOnly(DateTime.now());
  late var _visibleMonth = DateTime(_selectedDay.year, _selectedDay.month);
  var _calendarExpanded = false;
  var _handleDrag = 0.0;

  void _shiftMonth(int delta) {
    setState(() {
      final month = DateTime(_visibleMonth.year, _visibleMonth.month + delta);
      final day = _selectedDay.day.clamp(
        1,
        DateUtils.getDaysInMonth(month.year, month.month),
      );
      _visibleMonth = month;
      _selectedDay = DateTime(month.year, month.month, day);
    });
  }

  void _selectDay(DateTime day) {
    setState(() {
      _selectedDay = DateUtils.dateOnly(day);
      _visibleMonth = DateTime(day.year, day.month);
    });
  }

  void _setExpanded(bool value) {
    if (_calendarExpanded == value) return;
    setState(() => _calendarExpanded = value);
  }

  void _onHandleDrag(double dy) {
    _handleDrag += dy;
    if (_handleDrag.abs() < _dragThreshold) return;
    _setExpanded(_handleDrag > 0);
    _handleDrag = 0;
  }

  void _onHandleDragEnd(double velocity) {
    if (velocity.abs() > 200) _setExpanded(velocity > 0);
    _handleDrag = 0;
  }

  bool _onScroll(ScrollNotification n) {
    if (n is ScrollUpdateNotification) {
      final delta = n.scrollDelta ?? 0;
      if (delta > 2) _setExpanded(false);
      if (delta < -2 && n.metrics.pixels <= 0) _setExpanded(true);
    }
    if (n is OverscrollNotification && n.overscroll < 0) _setExpanded(true);
    return false;
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final schedule = _tab == AppTab.schedule;
    final listBottom = 96.0 + MediaQuery.paddingOf(context).bottom;

    return AnnotatedRegion(
      value: AppTheme.systemUi(Theme.brightnessOf(context)),
      child: Scaffold(
        backgroundColor: colors.background,
        body: Stack(
          children: [
            Column(
              children: [
                SafeArea(
                  bottom: false,
                  child: Column(
                    children: [
                      TopAppBar(onThemeToggle: widget.onThemeToggle),
                      if (schedule)
                        ScheduleCalendar(
                          visibleMonth: _visibleMonth,
                          selectedDay: _selectedDay,
                          expanded: _calendarExpanded,
                          onPreviousMonth: () => _shiftMonth(-1),
                          onNextMonth: () => _shiftMonth(1),
                          onDaySelected: _selectDay,
                          onHandleTap: () {
                            _handleDrag = 0;
                            _setExpanded(!_calendarExpanded);
                          },
                          onHandleDragUpdate: _onHandleDrag,
                          onHandleDragEnd: _onHandleDragEnd,
                        ),
                    ],
                  ),
                ),
                Expanded(
                  child: schedule
                      ? NotificationListener<ScrollNotification>(
                          onNotification: _onScroll,
                          child: ScheduleWeekList(
                            selectedDay: _selectedDay,
                            bottomPadding: listBottom,
                            onDaySelected: _selectDay,
                          ),
                        )
                      : const SizedBox.expand(),
                ),
              ],
            ),
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              child: BottomNavBar(
                currentTab: _tab,
                onTabSelected: (tab) => setState(() => _tab = tab),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
