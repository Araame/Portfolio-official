import 'package:flutter/material.dart';

class AppColors {
  static const Color primary = Color(0xFFF2F2F0);    
  static const Color secondary1 = Color(0xFFD9A560); 
  static const Color secondary2 = Color(0xFF6E4E39); 
  
  static const Color textMain = Colors.black;
  static const Color textSecondary = Color(0xFF6E4E39); 
}

ThemeData appTheme = ThemeData(
  useMaterial3: true,
  primaryColor: AppColors.primary,
  scaffoldBackgroundColor: Colors.white, 
  
  fontFamily: 'Lato',
  
  textTheme: const TextTheme(
    displayLarge: TextStyle(fontSize: 48, fontWeight: FontWeight.bold, color: AppColors.textMain),
    displayMedium: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: AppColors.textMain),
    titleLarge: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: AppColors.secondary2), 
    bodyLarge: TextStyle(fontSize: 16, color: AppColors.textMain),
    bodyMedium: TextStyle(fontSize: 14, color: AppColors.secondary2),
  ),

  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: AppColors.secondary2,
      foregroundColor: Colors.white,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8.0), 
      ),
      textStyle: const TextStyle(fontWeight: FontWeight.bold),
    ),
  ),
  
  textButtonTheme: TextButtonThemeData(
    style: TextButton.styleFrom(
      foregroundColor: AppColors.secondary2, 
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
      textStyle: const TextStyle(fontWeight: FontWeight.bold),
    ),
  ),
);