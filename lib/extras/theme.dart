import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeController extends GetxController {
  RxBool isDarkMode = false.obs;

  @override
  void onInit() {
    super.onInit();
    loadTheme();
  }

  Future<void> loadTheme() async {
    final prefs = await SharedPreferences.getInstance();
    final savedTheme = prefs.getBool('isDarkMode') ?? false;
    isDarkMode.value = savedTheme;
    Get.changeThemeMode(savedTheme ? ThemeMode.dark : ThemeMode.light);
  }

  Future<void> setDarkMode() async {
    final prefs = await SharedPreferences.getInstance();
    isDarkMode.value = true;
    await prefs.setBool('isDarkMode', true);
    Get.changeThemeMode(ThemeMode.dark);
  }

  Future<void> setLightMode() async {
    final prefs = await SharedPreferences.getInstance();
    isDarkMode.value = false;
    await prefs.setBool('isDarkMode', false);
    Get.changeThemeMode(ThemeMode.light);
  }
}
