import 'package:flutter/material.dart';
import 'package:gadget_sy/config/constants/colors.dart';

class DarkTheme {
  static ThemeData theme = ThemeData(
    brightness: Brightness.dark,
    scaffoldBackgroundColor: AppColors.darkBackground,
    primaryColor: AppColors.primary,
    useMaterial3: true,

    cardColor: AppColors.darkCard,

    colorScheme: const ColorScheme.dark(
      background: AppColors.darkBackground,
      onBackground: AppColors.darkText,
      secondaryContainer: AppColors.darkSubText,
      primary: AppColors.primary,
      secondary: AppColors.secondary,
    ),
  );
}
/// for the dark theme page 