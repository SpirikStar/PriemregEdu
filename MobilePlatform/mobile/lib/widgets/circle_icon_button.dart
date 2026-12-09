import 'package:material_ui/material_ui.dart';
import 'package:mobile/theme/app_colors.dart';
import 'package:mobile/widgets/app_icon.dart';

class CircleIconButton extends StatelessWidget {
  const CircleIconButton({
    super.key,
    required this.asset,
    this.iconSize = 20,
    this.onPressed,
  });

  final String asset;
  final double iconSize;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return IconButton(
      onPressed: onPressed ?? () {},
      style: IconButton.styleFrom(
        backgroundColor: colors.background,
        disabledBackgroundColor: colors.background,
        foregroundColor: colors.textPrimary,
        disabledForegroundColor: colors.textPrimary,
        fixedSize: const Size.square(36),
        padding: EdgeInsets.zero,
        shape: const CircleBorder(),
      ),
      icon: AppIcon(asset, size: iconSize, color: colors.textPrimary),
    );
  }
}
