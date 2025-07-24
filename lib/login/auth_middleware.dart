import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:pharmacy/login/login_func.dart';
import 'package:pharmacy/login/shared_preferences.dart';
import 'package:pharmacy/main.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthCheck extends GetMiddleware {
  @override
  int? priority = 0;

  @override
  RouteSettings? redirect(String? route) {
    if (loggdIin = true) {
      print('TRIGGERED');
      return const RouteSettings(name: '/Home');
    } else {
      print('TRIGGERED');
      return const RouteSettings(name: '/LoginScreen');
    }
  }
}
