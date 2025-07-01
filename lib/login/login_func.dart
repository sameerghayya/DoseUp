import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:pharmacy/extras/link.dart';
import 'package:http/http.dart' as http;
import 'package:pharmacy/home/home.dart';
import 'package:pharmacy/login/shared_preferences.dart';
import 'package:pharmacy/main.dart';

bool success = false;
Future<void> login(String username, String password) async {
  final url = Uri.parse('$link/api/pharmacist/login');
  try {
    final response = await http.post(url, headers: {
      'Accept': 'application/json',
    }, body: <String, String>{
      'username': username,
      'password': password,
    });
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final mytoken = data['token'];
      saveToken(mytoken);
      success = true;
      print(data);
      Get.to(() => Home());
    } else {
      print('Login failed:  ${response.body}, ${response.statusCode}');
      Get.snackbar(
        'Error',
        'Wrong username or password',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
        margin: EdgeInsets.all(16),
      );
    }
  } catch (e) {
    print('Error: $e');
  }
}
