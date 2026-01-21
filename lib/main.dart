import 'package:flutter/material.dart';
import 'package:gadget_sy/config/theme/theme.dart';
import 'package:gadget_sy/screens/home/homescreen.dart';
import 'package:gadget_sy/screens/onboarding/onboarding1.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: ThemeMode.system, // auto-switch
      home: const OnboardingScreen1(),
    );
  }
}
