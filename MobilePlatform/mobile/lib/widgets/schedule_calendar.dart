import 'package:material_ui/material_ui.dart';
import 'package:mobile/theme/app_colors.dart';
import 'package:mobile/widgets/app_icon.dart';
import 'package:mobile/widgets/circle_icon_button.dart';

class ScheduleCalendar extends StatelessWidget {
  const ScheduleCalendar({
    super.key,
    required this.mouth,
    required this.selectedDay,
    required this.onPreviousMouth,
    required this.onNextMouth,

    required this.onDaySelected,
  });

  final DateTime mouth;
  final DateTime selectedDay;

  final VoidCallback onPreviousMouth;
  final VoidCallback onNextMouth;

  final ValueChanged<DateTime> onDaySelected;

  static const _weekdays = ['ПН', 'ВТ', 'СР', 'ПТ', 'СБ', 'ВС'];
  static const _mouths = [
    'Январь',
    'Февраль',
    'Март',
    'Апрель',
    'Май',
    'Июнь',
    'Июль',
    'Август',
    'Сентябрь',
    'Октябрь',
    'Ноябрь',
    'Декабрь',
  ];

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final days = _dayInGrid(mouth);
    print(days);

    return ColoredBox(
      color: colors.surface,
      child: Column(
        spacing: 12,
        children: [
          Row(
            children: [
              Expanded(
                child: Text.rich(
                  TextSpan(
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: colors.textPrimary,
                    ),
                    children: [
                      TextSpan(text: _mouths[mouth.month - 1]),
                      const TextSpan(text: ' '),
                      TextSpan(
                        text: '${mouth.year}',
                        style: const TextStyle(color: AppColors.primary),
                      ),
                    ],
                  ),
                ),
              ),
              Row(
                spacing: 8,
                children: [
                  CircleIconButton(
                    asset: AppIcons.chevronLeft,
                    onPressed: onPreviousMouth,
                  ),
                  CircleIconButton(
                    asset: AppIcons.chevronRight,
                    onPressed: onNextMouth,
                  ),
                ],
              ),
            ],
          ),
          Column() // TODO: --
        ],
      ),
    );
  }

  static List<DateTime> _dayInGrid(DateTime mouth) {
    final first = DateTime(mouth.year, mouth.month);
    final start = first.subtract(
      Duration(days: first.weekday - DateTime.monday),
    );

    final weeks =
        ((DateUtils.getDaysInMonth(mouth.year, mouth.month) +
                    first.weekday -
                    DateTime.monday) /
                7)
            .ceil();

    return [for (var i = 0; i < weeks * 7; i++) start.add(Duration(days: i))];
  }
}
