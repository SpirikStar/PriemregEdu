import 'package:material_ui/material_ui.dart';
import 'package:mobile/theme/app_colors.dart';
import 'package:mobile/widgets/app_icon.dart';

class CircleIconButton extends StatelessWidget {
  const CircleIconButton({
    super.key,
    required this.asset,
    this.size = 36,
    this.iconSize = 20,
    this.onPressed,
  });

  final String asset;
  final double size;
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
        fixedSize: Size.square(size),
        minimumSize: Size.square(size),
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
        padding: EdgeInsets.zero,
        shape: const CircleBorder(),
      ),
      icon: AppIcon(asset, size: iconSize, color: colors.textPrimary),
    );
  }
}
