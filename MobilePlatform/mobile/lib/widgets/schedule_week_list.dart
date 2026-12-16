import 'package:material_ui/material_ui.dart';
import 'package:mobile/theme/app_colors.dart';
import 'package:mobile/widgets/schedule_calendar.dart';
import 'package:mobile/widgets/schedule_day_tile.dart';
import 'package:mobile/widgets/schedule_lesson_card.dart';

class ScheduleWeekList extends StatelessWidget {
  const ScheduleWeekList({
    super.key,
    required this.selectedDay,
    required this.bottomPadding,
    required this.onDaySelected,
    this.scrollController,
  });

  final DateTime selectedDay;
  final double bottomPadding;
  final ValueChanged<DateTime> onDaySelected;
  final ScrollController? scrollController;

  static const _lesson = (
    time: '12:40 - 14:10',
    title:
        'Учебная практика. Разработка модулей программного обеспечения для компьютерных систем',
    place: 'Очно, 160000, Вологда, Козлёнская улица, 45А, 1106',
  );

  @override
  Widget build(BuildContext context) {
    final week = ScheduleCalendar.weekOf(selectedDay);

    return ColoredBox(
      color: context.colors.background,
      child: ListView.separated(
        controller: scrollController,
        padding: EdgeInsets.fromLTRB(12, 12, 12, bottomPadding),
        itemCount: week.length,
        separatorBuilder: (_, _) => const SizedBox(height: 12),
        itemBuilder: (context, index) {
          final day = week[index];
          final open = DateUtils.isSameDay(day, selectedDay);

          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              ScheduleDayTile(
                day: day,
                expanded: open,
                onTap: () => onDaySelected(day),
              ),
              AnimatedSize(
                duration: const Duration(milliseconds: 280),
                curve: Curves.easeInOutCubic,
                alignment: Alignment.topCenter,
                child: open
                    ? Padding(
                        padding: const EdgeInsets.only(top: 12),
                        child: Column(
                          spacing: 8,
                          children: [
                            for (var i = 0; i < 3; i++)
                              ScheduleLessonCard(
                                time: _lesson.time,
                                title: _lesson.title,
                                place: _lesson.place,
                              ),
                          ],
                        ),
                      )
                    : const SizedBox(width: double.infinity),
              ),
            ],
          );
        },
      ),
    );
  }
}
