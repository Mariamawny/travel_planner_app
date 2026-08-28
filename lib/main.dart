import 'package:flutter/material.dart';
import 'app_theme.dart';
import 'screens/welcome_screen.dart';

void main() {
  runApp(const RehlatyApp());
}

class RehlatyApp extends StatelessWidget {
  const RehlatyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Rehlaty',
      theme: appTheme(),
      home: const WelcomeScreen(),
    );
  }
}
