import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

// TODO: flutter pub add flutter_svg

class AppIcon extends StatelessWidget {
  const AppIcon({
    super.key,
    required this.assetPath,
    this.size = 24,
    this.color,
  });

  final String assetPath;
  final double size;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return SvgPicture.asset(
      assetPath,
      width: size,
      height: size,
      colorFilter: color != null
          ? ColorFilter.mode(color!, BlendMode.srcIn)
          : null,
    );
  }
}

abstract final class AppIcons {
  static const String home = 'assets/icons/home.svg';
  static const String schedule = 'assets/icons/schedule.svg';
  static const String journal = 'assets/icons/journal.svg';
  static const String chat = 'assets/icons/chat.svg';
  static const String profile = 'assets/icons/profile.svg';
}
