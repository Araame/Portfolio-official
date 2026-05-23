// lib/main.dart
import 'package:flutter/material.dart';
import 'theme/app_theme.dart';
import 'screens/portfolio.dart';

void main() {
  runApp(const PortfolioApp());
}

class PortfolioApp extends StatelessWidget {
  const PortfolioApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Arame Dieng Portfolio',
      theme: appTheme, 
      debugShowCheckedModeBanner: false,
      home: const PortfolioPage(), 
    );
  }
}