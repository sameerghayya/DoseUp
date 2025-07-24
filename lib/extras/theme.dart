import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeController extends GetxController {
  var isDarkMode = false.obs;

  @override
  void onInit() {
    loadTheme();
    super.onInit();
  }

  Future<void> loadTheme() async {
    final pref = await SharedPreferences.getInstance();
    bool savedDarkMode = pref.getBool('isDarkMode') ?? false;
    isDarkMode.value = savedDarkMode;
    Get.changeTheme(savedDarkMode ? ThemeData.dark() : ThemeData.light());
  }

  Future<void> setDarkMode() async {
    final pref = await SharedPreferences.getInstance();
    await pref.setBool('isDarkMode', true);
    isDarkMode.value = true;
    Get.changeTheme(ThemeData.dark());
  }

  Future<void> setLightMode() async {
    final pref = await SharedPreferences.getInstance();
    await pref.setBool('isDarkMode', false);
    isDarkMode.value = false;
    Get.changeTheme(ThemeData.light());
  }
}
