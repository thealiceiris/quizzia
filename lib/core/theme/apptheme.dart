import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:quizzia/core/theme/appcolors.dart';

final ThemeData appTheme = ThemeData(
  primaryColor: quizziaOrange,
  scaffoldBackgroundColor: quizziaWhite,
  appBarTheme: appBarTheme,
  useMaterial3: true,
  splashColor: Colors.transparent,
  highlightColor: Colors.transparent,
  fontFamily: GoogleFonts.raleway().fontFamily,
  inputDecorationTheme: inputDecorationTheme,
  textTheme: GoogleFonts.ralewayTextTheme(
    const TextTheme(
      displaySmall: TextStyle(fontSize: 15),
      displayMedium: TextStyle(fontSize: 16),
      displayLarge: TextStyle(fontSize: 17),
      headlineSmall: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
      headlineMedium: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
      headlineLarge: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
    ),
  ),
);

// * INPUT DECORATION THEME
final InputDecorationTheme inputDecorationTheme = InputDecorationTheme(
  errorStyle: GoogleFonts.raleway(fontSize: 15, color: quizziaErrorRed),
  hintStyle: GoogleFonts.raleway(fontSize: 14, color: const Color(0xFF69696B)),
);

//* APPBAR THEME
final AppBarTheme appBarTheme = AppBarTheme(
  backgroundColor: quizziaWhite,
  centerTitle: false,
  elevation: 0,
  titleTextStyle: GoogleFonts.raleway(
    fontSize: 18,
    fontWeight: FontWeight.w600,
    color: Colors.black,
  ),
);
