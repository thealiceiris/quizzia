import 'package:flutter/material.dart';
import 'package:quizzia/core/theme/apptheme.dart';
import 'package:quizzia/quiz_dialog_impl_outline/quizsettings_provider.dart';
import 'package:quizzia/src/screens/home.dart';
import 'package:provider/provider.dart';
// import 'package:quizzia/src/screens/splash_screen.dart';


void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => QuizSettings(),
      child: const MyApp(),
    
  ));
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



