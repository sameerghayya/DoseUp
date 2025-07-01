import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pharmacy/extras/theme.dart';
import 'package:pharmacy/login/log_in.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'DoseUp',
      themeMode: ThemeService().theme,
      darkTheme: ThemeData.dark(),
      debugShowCheckedModeBanner: false,
      home: LoginScreen(),
    );
  }
}
