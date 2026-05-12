import 'package:flutter/material.dart';
import 'package:task_manager_application/theme/app_text_theme.dart';

class AppInputTheme {
  static InputDecorationTheme lightInputTheme = InputDecorationTheme(
    labelStyle: AppTextTheme.lightTextTheme.labelSmall,
    hintStyle: AppTextTheme.lightTextTheme.bodySmall,
    errorStyle: AppTextTheme.lightTextTheme.bodySmall,
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(10),
      borderSide: const BorderSide(color: Colors.black, width: 1),
    ),

    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(10),
      borderSide: const BorderSide(color: Colors.black, width: 1),
    ),

    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(10),
      borderSide: const BorderSide(color: Colors.black, width: 2),
    ),

    errorBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(10),
      borderSide: const BorderSide(color: Colors.red, width: 1),
    ),
  );

  static InputDecorationTheme darkInputTheme = InputDecorationTheme(
    labelStyle: AppTextTheme.darkTextTheme.labelSmall,
    hintStyle: AppTextTheme.darkTextTheme.bodySmall,
    errorStyle: const TextStyle(color: Colors.red, fontSize: 12),

    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(10),
      borderSide: const BorderSide(color: Colors.white, width: 1),
    ),

    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(10),
      borderSide: const BorderSide(color: Colors.white, width: 1),
    ),

    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(10),
      borderSide: const BorderSide(color: Colors.white, width: 2),
    ),
  );
}
