import 'package:material_ui/material_ui.dart';
import 'package:mobile/theme/app_colors.dart';
import 'package:mobile/widgets/app_icon.dart';
import 'package:mobile/widgets/circle_icon_button.dart';

class TopAppBar extends StatelessWidget {
  const TopAppBar({
    super.key,
    this.onSearch,
    this.onThemeToggle,
    this.onNotifications,
  });

  final VoidCallback? onSearch;
  final VoidCallback? onThemeToggle;
  final VoidCallback? onNotifications;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final isDark = Theme.brightnessOf(context) == Brightness.dark;

    return DecoratedBox(
      decoration: BoxDecoration(
        color: colors.surface,
        border: Border(bottom: BorderSide(color: colors.border)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            CircleIconButton(
              asset: AppIcons.search,
              onPressed: onSearch,
            ),
            Row(
              spacing: 12,
              children: [
                CircleIconButton(
                  asset: isDark ? AppIcons.moon : AppIcons.sun,
                  iconSize: isDark ? 28 : 20,
                  onPressed: onThemeToggle,
                ),
                CircleIconButton(
                  asset: AppIcons.bell,
                  onPressed: onNotifications,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
