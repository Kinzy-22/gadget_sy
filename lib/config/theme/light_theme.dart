import 'package:flutter/material.dart';
import 'package:gadget_sy/config/constants/colors.dart';

class LightTheme {
  static ThemeData theme = ThemeData(
    brightness: Brightness.light,
    scaffoldBackgroundColor: AppColors.lightBackground,
    primaryColor: AppColors.primary,
    useMaterial3: true,

    cardColor: AppColors.lightCard,

    colorScheme: const ColorScheme.light(
      background: AppColors.lightBackground,
      onBackground: AppColors.lightText,
      secondaryContainer: AppColors.lightSubText,
      primary: AppColors.primary,
      secondary: AppColors.secondary,
    ),
  );
}

/// for the light theme page

