import 'package:app_mycontact/screens/core.dart';
import 'package:app_mycontact/screens/presente_avere.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  bool isDark = false;

  // حالة التقدم المشتركة بين الصفحات
  final GameProgress progress = GameProgress();

  void toggleTheme() {
    setState(() {
      isDark = !isDark;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      themeMode: isDark ? ThemeMode.dark : ThemeMode.light,

      // 🎨 ثيم النهار
      theme: ThemeData(
        brightness: Brightness.light,
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF3E4A59),
          foregroundColor: Colors.white,
        ),
        scaffoldBackgroundColor: const Color(0xFFF7F7F7),
      ),

      // 🌙 ثيم الليل
      darkTheme: ThemeData(
        brightness: Brightness.dark,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.black87,
          foregroundColor: Colors.white,
        ),
      ),

      // 📄 الصفحة الأولى
      home: PresenteAvereScreen(
        onToggleTheme: toggleTheme,
        progress: progress,
      ),
    );
  }
}
