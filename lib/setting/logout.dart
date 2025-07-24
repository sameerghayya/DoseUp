import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pharmacy/extras/link.dart';
import 'package:http/http.dart' as http;
import 'package:pharmacy/login/login_func.dart';
import 'package:pharmacy/login/shared_preferences.dart';

Future<void> logout(String token) async {
  final url = Uri.parse('$link/api/pharmacist/logout');
  final response = await http.post(
    url,
    headers: {
      'authorization': 'Bearer $token',
      'Accept': 'application/json',
    },
  );
  if (response.statusCode == 200) {
    print('Logged out successfully');
    await clearToken();
    loggdIin = false;
    Get.offNamed('/LoginScreen');
  } else {
    print('Logout failed: ${response.statusCode}');
    Get.snackbar(
      'Error',
      'Cannot Logout',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.red,
      colorText: Colors.white,
      margin: const EdgeInsets.all(16),
    );
  }
}
