import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:pharmacy/extras/splashFunction.dart';

class Splashscreen extends StatelessWidget {
  Splashscreen({super.key});
  final AuthController myauth = Get.put(AuthController());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(child: CircularProgressIndicator(color: Colors.white)),
    );
  }
}
