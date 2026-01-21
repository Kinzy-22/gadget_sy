import 'package:flutter/material.dart';

class AppTextStyles {
  static TextStyle heading1(BuildContext context) => TextStyle(
        fontSize: 26,
        fontWeight: FontWeight.bold,
        fontFamily: 'Ubuntu',
        color: Theme.of(context).colorScheme.onBackground,
      );

  static TextStyle heading2(BuildContext context) => TextStyle(
        fontSize: 22,
        fontWeight: FontWeight.w600,
        fontFamily: 'Ubuntu',
        color: Theme.of(context).colorScheme.onBackground,
      );

  static TextStyle body(BuildContext context) => TextStyle(
        fontSize: 16,
        fontFamily: 'Ubuntu',
        color: Theme.of(context).colorScheme.onBackground,
      );

        static TextStyle bodymedium(BuildContext context) => TextStyle(
        fontSize: 14,
        fontFamily: 'Ubuntu',
        color: Theme.of(context).colorScheme.onBackground,
      );

  static TextStyle small(BuildContext context) => TextStyle(
        fontSize: 10,
        fontFamily: 'Ubuntu',
        color: Theme.of(context).colorScheme.onSecondaryContainer,
      );
}
