import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ThemeService {
  final _themeMode = ThemeMode.light.obs;

  ThemeMode get theme => _themeMode.value;

  void switchTheme(bool isDarkMode) {
    _themeMode.value = isDarkMode ? ThemeMode.dark : ThemeMode.light;
    Get.changeThemeMode(_themeMode.value);
  }
}
