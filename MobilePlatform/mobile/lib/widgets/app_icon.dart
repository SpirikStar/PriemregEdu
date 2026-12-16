import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

class AppIcon extends StatelessWidget {
  const AppIcon(
    this.asset, {
    super.key,
    this.size = 24,
    this.color,
  });

  final String asset;
  final double size;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return SvgPicture.asset(
      asset,
      width: size,
      height: size,
      colorFilter: color == null
          ? null
          : ColorFilter.mode(color!, BlendMode.srcIn),
    );
  }
}

abstract final class AppIcons {
  static const search = 'assets/icons/search.svg';
  static const sun = 'assets/icons/sun.svg';
  static const moon = 'assets/icons/moon.svg';
  static const bell = 'assets/icons/bell.svg';
  static const chevronLeft = 'assets/icons/chevron_left.svg';
  static const chevronRight = 'assets/icons/chevron_right.svg';
  static const arrowRight = 'assets/icons/arrow_right.svg';
  static const arrowUpRight = 'assets/icons/arrow_up_right.svg';
  static const home = 'assets/icons/home.svg';
  static const calendar = 'assets/icons/calendar.svg';
  static const academicCap = 'assets/icons/academic_cap.svg';
  static const chat = 'assets/icons/chat.svg';
  static const user = 'assets/icons/user.svg';
}
