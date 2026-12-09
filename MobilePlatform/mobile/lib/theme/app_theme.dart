import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mobile/theme/app_colors.dart';

abstract final class AppTheme {
  static ThemeData light() => _theme(AppColors.light, Brightness.light);

  static ThemeData dark() => _theme(AppColors.dark, Brightness.dark);

  static ThemeData _theme(AppColors colors, Brightness brightness) {
    return ThemeData(
      brightness: brightness,
      fontFamily: 'Gilroy',
      scaffoldBackgroundColor: colors.background,
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.primary,
        brightness: brightness,
        primary: AppColors.primary,
        surface: colors.surface,
      ),
      extensions: [colors],
    );
  }

  static SystemUiOverlayStyle systemUi(Brightness brightness) {
    final isDark = brightness == Brightness.dark;
    final colors = isDark ? AppColors.dark : AppColors.light;

    return SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: isDark ? Brightness.light : Brightness.dark,
      statusBarBrightness: isDark ? Brightness.dark : Brightness.light,
      systemNavigationBarColor: colors.surface,
      systemNavigationBarIconBrightness:
          isDark ? Brightness.light : Brightness.dark,
    );
  }
}
