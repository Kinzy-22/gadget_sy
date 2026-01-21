// to connect both theme files 

import 'package:flutter/material.dart';
import 'package:gadget_sy/config/theme/light_theme.dart';
import 'dark_theme.dart';

class AppTheme {
  static ThemeData light = LightTheme.theme;
  static ThemeData dark = DarkTheme.theme;
}
