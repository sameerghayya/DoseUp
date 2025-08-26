import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pharmacy/extras/link.dart';
import 'package:http/http.dart' as http;
import 'package:pharmacy/login/shared_preferences.dart';

class LogoutController extends GetxController {
  var isLoading = false.obs;
  Future<void> logout(String token) async {
    final url = Uri.parse('$link/api/pharmacist/logout');
    try {
      isLoading.value = true;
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
        Get.snackbar(
          'Logged Out',
          'You can Login again now',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.green,
          colorText: Colors.black,
          margin: const EdgeInsets.all(16),
        );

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
    } catch (e) {
      Get.snackbar(
        'Error',
        '${e}',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
        margin: const EdgeInsets.all(16),
      );
    } finally {
      isLoading.value = false;
    }
  }
}
