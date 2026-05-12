import 'package:flutter/material.dart';
import 'package:task_manager_application/theme/app_button_theme.dart';
import 'package:task_manager_application/theme/app_input_theme.dart';
import 'package:task_manager_application/theme/app_text_theme.dart';

class AppTheme {
  static final ThemeData lightTheme = ThemeData(
    brightness: Brightness.light,
    primaryColor: Colors.black,
    scaffoldBackgroundColor: Colors.white,
    textTheme: AppTextTheme.lightTextTheme,

    inputDecorationTheme: AppInputTheme.lightInputTheme,
    elevatedButtonTheme: AppButtonTheme.lightElevatedButtonTheme,
  );

  static final ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,
    primaryColor: Colors.white,
    dividerColor: Colors.black,
    scaffoldBackgroundColor: Colors.black,
    textTheme: AppTextTheme.darkTextTheme,

    inputDecorationTheme: AppInputTheme.darkInputTheme,
    elevatedButtonTheme: AppButtonTheme.darkElevatedButtonTheme,
  );
}
