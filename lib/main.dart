import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/theme_provider.dart';
import 'screens/main_shell.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => ThemeProvider(),
      child: const ValorantLineupApp(),
    ),
  );
}

class ValorantLineupApp extends StatelessWidget {
  const ValorantLineupApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeProvider>(
      builder: (context, themeProvider, _) {
        return MaterialApp(
          title: 'Valorant Lineups',
          debugShowCheckedModeBanner: false,
          themeMode: themeProvider.themeMode,
          darkTheme: ThemeData(
            colorScheme: ColorScheme.dark(
              primary: Colors.red,
              secondary: Colors.red.shade400,
              surface: const Color(0xFF0F1923),
            ),
            scaffoldBackgroundColor: const Color(0xFF0F1923),
            navigationBarTheme: NavigationBarThemeData(
              backgroundColor: const Color(0xFF1A2332),
              indicatorColor: Colors.red.withAlpha(40),
            ),
          ),
          theme: ThemeData(
            colorScheme: ColorScheme.light(
              primary: Colors.red.shade700,
              secondary: Colors.red.shade500,
              surface: const Color(0xFFF5F5F5),
            ),
            scaffoldBackgroundColor: const Color(0xFFF5F5F5),
            navigationBarTheme: NavigationBarThemeData(
              backgroundColor: Colors.white,
              indicatorColor: Colors.red.withAlpha(30),
            ),
          ),
          home: const MainShell(),
        );
      },
    );
  }
}
