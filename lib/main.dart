import 'package:flutter/material.dart';
import 'package:quizzia/core/theme/apptheme.dart';
import 'package:quizzia/src/screens/about_me.dart';
import 'package:quizzia/src/screens/home.dart';
import 'package:quizzia/src/screens/onboarding_screen.dart';
import 'package:quizzia/src/screens/splash_screen.dart';
// import 'package:quizzia/src/screens/splash_screen.dart';


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});


  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Quizzia',
      home:  HomeScreen(),
      theme: AppTheme.lightTheme,
    );
  }
}
