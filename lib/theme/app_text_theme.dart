import 'package:flutter/material.dart';

class AppTextTheme {
  static const TextTheme lightTextTheme = TextTheme(
    headlineLarge: TextStyle(
      fontFamily: 'Schyler',
      fontSize: 40,
      fontWeight: FontWeight.bold,
      color: Colors.black,
      letterSpacing: 0.5,
    ),
    bodyMedium: TextStyle(
      fontSize: 16,
      color: Color.fromARGB(125, 0, 0, 0),
      fontFamily: 'plainText',
    ),
    labelSmall: TextStyle(
      fontFamily: 'plainText',
      fontSize: 13,
      fontWeight: FontWeight.normal,
      color: Color.fromARGB(136, 0, 0, 0),
    ),
    bodySmall: TextStyle(
      fontFamily: 'plainText',
      fontSize: 16,
      fontWeight: FontWeight.normal,
      color: Colors.red,
    ),
  );

  static const TextTheme darkTextTheme = TextTheme(
    headlineLarge: TextStyle(
      fontFamily: 'Schyler',
      fontSize: 40,
      fontWeight: FontWeight.bold,
      color: Colors.white,
      letterSpacing: 0.5,
    ),

    bodyMedium: TextStyle(
      fontSize: 16,
      color: Colors.white,
      fontFamily: 'plainText',
    ),
    labelSmall: TextStyle(
      fontFamily: 'plainText',
      fontSize: 16,
      fontWeight: FontWeight.normal,
      color: Color.fromARGB(132, 255, 255, 255),
    ),
    labelLarge: TextStyle(
      fontFamily: 'plainText',
      fontSize: 20,
      fontWeight: FontWeight.w500,
      color: Colors.black,
    ),
    bodySmall: TextStyle(
      fontFamily: 'plainText',
      fontSize: 16,
      fontWeight: FontWeight.normal,
      color: Colors.red,
    ),
  );
}
