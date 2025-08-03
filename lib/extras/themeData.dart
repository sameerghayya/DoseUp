import 'dart:ui';
import 'package:flutter/material.dart';

final Color mySeedColor1 = Colors.deepPurpleAccent;
final Color mySeedColor2 = Colors.purpleAccent;
final ThemeData lightTheme = ThemeData(
  useMaterial3: true,
  colorScheme: ColorScheme.fromSeed(
    seedColor: mySeedColor1,
    brightness: Brightness.light,
  ),
);

final ThemeData darkTheme = ThemeData(
  useMaterial3: true,
  colorScheme: ColorScheme.fromSeed(
    seedColor: mySeedColor2,
    brightness: Brightness.dark,
  ),
);
