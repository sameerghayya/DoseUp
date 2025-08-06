import 'dart:ui';
import 'package:flutter/material.dart';

final Color mySeedColor1 = Colors.deepPurpleAccent;
final Color mySeedColor2 = Colors.purpleAccent.shade700;
final ThemeData lightTheme = ThemeData(
  useMaterial3: true,
  colorScheme: ColorScheme.fromSeed(
    seedColor: mySeedColor2,
    brightness: Brightness.light,
  ),
  navigationBarTheme: NavigationBarThemeData(
      indicatorColor: mySeedColor1,
      iconTheme: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return const IconThemeData(color: Colors.white, size: 26);
        }

        return const IconThemeData(color: Colors.black, size: 24);
      })),
);

final ThemeData darkTheme = ThemeData(
  useMaterial3: true,
  colorScheme: ColorScheme.fromSeed(
    seedColor: mySeedColor1,
    brightness: Brightness.dark,
  ),
  navigationBarTheme: NavigationBarThemeData(
      indicatorColor: mySeedColor1,
      iconTheme: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return const IconThemeData(color: Colors.white, size: 26);
        }

        return const IconThemeData(color: Colors.white, size: 24);
      })),
);
