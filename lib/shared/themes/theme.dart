import 'package:flutter/material.dart';
import 'colors.dart';
import 'text.dart';

var appTheme = ThemeData(
  brightness: Brightness.light, // الوضع الافتراضي فاتح
  appBarTheme: const AppBarTheme(
    backgroundColor: Color(0xFF3E4A59), // رمادي أزرق غامق مريح
    foregroundColor: Colors.white,
  ),
  floatingActionButtonTheme: const FloatingActionButtonThemeData(
    backgroundColor: Colors.teal,
    foregroundColor: Colors.white,
  ),
  scaffoldBackgroundColor: const Color(0xFFF3F3F3), // رمادي فاتح جدًا مريح
  textTheme: TextTheme(
    displayLarge: h1,
    displayMedium: h2,
    displaySmall: h3,
    headlineMedium: h4,
    headlineSmall: h5,
    titleLarge: title1,
    titleSmall: title2,
    bodyLarge: body,
    bodySmall: caption,
  ),
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: Colors.teal[700],
      foregroundColor: Colors.white,
      textStyle: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
    ),
  ),
);
