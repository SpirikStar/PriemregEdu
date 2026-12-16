import 'package:material_ui/material_ui.dart';
import 'package:mobile/theme/app_colors.dart';
import 'package:mobile/widgets/app_icon.dart';
import 'package:mobile/widgets/circle_icon_button.dart';

class ScheduleCalendar extends StatelessWidget {
  const ScheduleCalendar({
    super.key,
    required this.visibleMonth,
    required this.selectedDay,
    required this.expanded,
    required this.onPreviousMonth,
    required this.onNextMonth,
    required this.onDaySelected,
    this.onHandleTap,
    this.onHandleDragUpdate,
    this.onHandleDragEnd,
  });

  final DateTime visibleMonth;
  final DateTime selectedDay;
  final bool expanded;
  final VoidCallback onPreviousMonth;
  final VoidCallback onNextMonth;
  final ValueChanged<DateTime> onDaySelected;
  final VoidCallback? onHandleTap;
  final ValueChanged<double>? onHandleDragUpdate;
  final ValueChanged<double>? onHandleDragEnd;

  static const cellSize = 32.0;
  static const _weekend = Color(0xFFFF4443);
  static const _weekdays = ['ПН', 'ВТ', 'СР', 'ЧТ', 'ПТ', 'СБ', 'ВС'];
  static const _months = [
    'Январь', 'Февраль', 'Март', 'Апрель', 'Май', 'Июнь',
    'Июль', 'Август', 'Сентябрь', 'Октябрь', 'Ноябрь', 'Декабрь',
  ];

  static List<DateTime> weekOf(DateTime day) {
    final start = day.subtract(Duration(days: day.weekday - DateTime.monday));
    return [for (var i = 0; i < 7; i++) start.add(Duration(days: i))];
  }

  static List<DateTime> daysInMonthGrid(DateTime month) {
    final first = DateTime(month.year, month.month);
    final start = first.subtract(
      Duration(days: first.weekday - DateTime.monday),
    );
    final leading = first.weekday - DateTime.monday;
    final count = DateUtils.getDaysInMonth(month.year, month.month);
    final weeks = ((count + leading) / 7).ceil();
    return [for (var i = 0; i < weeks * 7; i++) start.add(Duration(days: i))];
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final days = expanded ? daysInMonthGrid(visibleMonth) : weekOf(selectedDay);

    return ColoredBox(
      color: colors.surface,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
        child: Column(
          spacing: 12,
          children: [
            SizedBox(
              height: 36,
              child: Row(
                children: [
                  Expanded(
                    child: Row(
                      spacing: 4,
                      children: [
                        Text(
                          _months[visibleMonth.month - 1],
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                            height: 1,
                            color: colors.textPrimary,
                          ),
                        ),
                        Text(
                          '${visibleMonth.year}',
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                            height: 1,
                            color: AppColors.primary,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Row(
                    spacing: 8,
                    children: [
                      CircleIconButton(
                        asset: AppIcons.chevronLeft,
                        onPressed: onPreviousMonth,
                      ),
                      CircleIconButton(
                        asset: AppIcons.chevronRight,
                        onPressed: onNextMonth,
                      ),
                    ],
                  ),
                ],
              ),
            ),
            AnimatedSize(
              duration: const Duration(milliseconds: 220),
              curve: Curves.easeInOut,
              alignment: Alignment.topCenter,
              child: Column(
                spacing: 4,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      for (final label in _weekdays)
                        SizedBox(
                          width: cellSize,
                          child: Text(
                            label,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              height: 1.2,
                              color: colors.textMuted,
                            ),
                          ),
                        ),
                    ],
                  ),
                  for (var i = 0; i < days.length; i += 7)
                    SizedBox(
                      height: cellSize,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          for (final day in days.sublist(i, i + 7))
                            _DayCell(
                              day: day,
                              outside: day.month != visibleMonth.month,
                              selected: DateUtils.isSameDay(day, selectedDay),
                              onTap: () => onDaySelected(day),
                            ),
                        ],
                      ),
                    ),
                ],
              ),
            ),
            GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: onHandleTap,
              onVerticalDragUpdate: (d) =>
                  onHandleDragUpdate?.call(d.delta.dy),
              onVerticalDragEnd: (d) =>
                  onHandleDragEnd?.call(d.primaryVelocity ?? 0),
              child: SizedBox(
                height: 24,
                width: double.infinity,
                child: Center(
                  child: Container(
                    width: 40,
                    height: 4,
                    decoration: BoxDecoration(
                      color: colors.background,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DayCell extends StatelessWidget {
  const _DayCell({
    required this.day,
    required this.outside,
    required this.selected,
    required this.onTap,
  });

  final DateTime day;
  final bool outside;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final weekend =
        day.weekday == DateTime.saturday || day.weekday == DateTime.sunday;

    final color = selected
        ? AppColors.primary
        : outside
            ? colors.textMuted
            : weekend
                ? ScheduleCalendar._weekend
                : colors.textPrimary;

    return SizedBox(
      width: ScheduleCalendar.cellSize,
      height: ScheduleCalendar.cellSize,
      child: InkWell(
        onTap: onTap,
        customBorder: const CircleBorder(),
        child: Center(
          child: Text(
            '${day.day}',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              height: 1,
              color: color,
            ),
          ),
        ),
      ),
    );
  }
}
