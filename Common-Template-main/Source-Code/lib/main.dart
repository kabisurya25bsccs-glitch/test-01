import "package:flutter/material.dart";
import "screens/home_screen.dart";

void main() {
  runApp(const BusBuddyApp());
}

class BusBuddyApp extends StatelessWidget {
  const BusBuddyApp({super.key});

  @override
  Widget build(BuildContext context) {
    const bg = Color(0xFF0B0B0B);
    const yellow = Color(0xFFFFD400);
    return MaterialApp(
      title: "BusBuddy",
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: bg,
        colorScheme: const ColorScheme.dark(
          primary: yellow,
          secondary: Colors.white,
          surface: Color(0xFF1A1A1A),
          onPrimary: Colors.black,
          onSurface: Colors.white,
        ),
        textTheme: const TextTheme(
          headlineLarge: TextStyle(fontSize: 40, fontWeight: FontWeight.w800, color: Colors.white),
          headlineMedium: TextStyle(fontSize: 30, fontWeight: FontWeight.w800, color: Colors.white),
          titleLarge: TextStyle(fontSize: 26, fontWeight: FontWeight.w700, color: Colors.white),
          bodyLarge: TextStyle(fontSize: 22, fontWeight: FontWeight.w600, color: Colors.white),
          bodyMedium: TextStyle(fontSize: 20, fontWeight: FontWeight.w600, color: Colors.white),
          labelLarge: TextStyle(fontSize: 22, fontWeight: FontWeight.w800, color: Colors.black),
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: bg,
          foregroundColor: yellow,
          elevation: 0,
          centerTitle: true,
          titleTextStyle: TextStyle(fontSize: 30, fontWeight: FontWeight.w900, color: yellow),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: yellow,
            foregroundColor: Colors.black,
            minimumSize: const Size.fromHeight(64),
            textStyle: const TextStyle(fontSize: 22, fontWeight: FontWeight.w800),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          ),
        ),
      ),
      home: const HomeScreen(),
    );
  }
}
