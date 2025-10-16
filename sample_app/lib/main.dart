import 'package:flutter/material.dart';
import 'core/theme/app_theme.dart';
import 'features/showcase/view/showcase_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Simple UI Kit Showcase',
      theme: AppTheme.lightTheme, // Usando nosso tema customizado
      debugShowCheckedModeBanner: false,
      home: const ShowcasePage(),
    );
  }
}