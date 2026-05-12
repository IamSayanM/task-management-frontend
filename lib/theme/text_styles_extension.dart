import 'package:flutter/material.dart';

extension TextStyles on BuildContext {
  TextStyle get label => Theme.of(this).textTheme.labelSmall!;
  TextStyle get buttonText => Theme.of(this).textTheme.labelLarge!;
  TextStyle get heading => Theme.of(this).textTheme.headlineLarge!;
  TextStyle get body => Theme.of(this).textTheme.bodyMedium!;
  TextStyle get error => Theme.of(this).textTheme.bodySmall!;
}
