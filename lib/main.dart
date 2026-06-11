import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const ValorantLineupApp());
}

class ValorantLineupApp extends StatelessWidget {
  const ValorantLineupApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Valorant Lineups',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.dark(
          primary: Colors.red,
          secondary: Colors.red.shade400,
          surface: const Color(0xFF0F1923),
        ),
        scaffoldBackgroundColor: const Color(0xFF0F1923),
      ),
      home: const HomeScreen(),
    );
  }
}
