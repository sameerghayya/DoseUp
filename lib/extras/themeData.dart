import 'dart:ui';
import 'package:flutter/material.dart';

final Color mySeedColor = Colors.deepPurpleAccent;

final ThemeData lightTheme = ThemeData(
  useMaterial3: true,
  colorScheme: ColorScheme.fromSeed(
    seedColor: mySeedColor,
    brightness: Brightness.light,
  ),
);

final ThemeData darkTheme = ThemeData(
  useMaterial3: true,
  colorScheme: ColorScheme.fromSeed(
    seedColor: mySeedColor,
    brightness: Brightness.dark,
  ),
);
