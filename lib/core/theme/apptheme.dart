import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:quizzia/core/theme/appcolors.dart';

class AppTheme {
  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    primaryColor: quizziaOrange,
    scaffoldBackgroundColor: quizziaWhite,
    splashColor: Colors.transparent,
    highlightColor: Colors.transparent,

    fontFamily: GoogleFonts.raleway().fontFamily,

    textTheme: GoogleFonts.ralewayTextTheme(
      const TextTheme(
        headlineLarge: TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.w400,
          color: quizziaBlack,
        ),
        headlineMedium: TextStyle(
          fontSize: 22,
          fontWeight: FontWeight.bold,
          color: quizziaBlack,
        ),
        headlineSmall: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: quizziaBlack,
        ),

        bodyMedium: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w400,
          color: quizziaBlack,
        ),
        bodySmall: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w400,
          color: quizziaBlack,
        ),

        displayLarge: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w400,
          color: quizziaBlack,
        ),
        displayMedium: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w400,
          color: quizziaBlack,
        ),
        displaySmall: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w400,
          color: quizziaBlack,
        ),

        labelLarge: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.bold,
          color: quizziaWhite,
        ),
      ),
    ),

    //* AppBar theme
    appBarTheme: AppBarTheme(
      backgroundColor: quizziaWhite,
      elevation: 0,
      centerTitle: false,
      titleTextStyle: GoogleFonts.raleway(
        fontSize: 20,
        fontWeight: FontWeight.bold,
        color: quizziaBlack,
      ),
    ),

    inputDecorationTheme: InputDecorationTheme(
      hintStyle: GoogleFonts.raleway(fontSize: 14, color: quizziaGrey),
      errorStyle: GoogleFonts.raleway(fontSize: 15, color: quizziaErrorRed),
    ),
  );
}
