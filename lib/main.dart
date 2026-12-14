import 'package:flutter/material.dart';

import 'screens/exam_list_screen.dart';
import 'widgets/app_colors.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Распоред за испити',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: AppColors.ink),
        scaffoldBackgroundColor: AppColors.background,
        appBarTheme: const AppBarTheme(
          backgroundColor: AppColors.ink,
          foregroundColor: Colors.white,
          centerTitle: true,
        ),
      ),
      home: const ExamListScreen(),
    );
  }
}
