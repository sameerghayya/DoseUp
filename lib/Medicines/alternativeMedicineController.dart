import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:pharmacy/Medicines/medicinesClass.dart';
import 'package:pharmacy/extras/link.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;

class Alternativemedicinecontroller extends GetxController {
  var medicines = <Medicine>[].obs;
  var isLoading = false.obs;

  Future<void> alternatives(String barcode) async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('login_token');

    try {
      isLoading.value = true;
      final response = await http.get(
        Uri.parse('$link/api/showAlternativeMedicines/$barcode'),
        headers: {
          'Authorization': 'Bearer $token',
          'Accept': 'application/json',
        },
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final List<dynamic> altList = data['alternatives'] ?? [];

        medicines.value = altList.map((e) => Medicine.fromJson(e)).toList();
      } else {
        Get.snackbar(
          "Error",
          "Failed to fetch alternatives (status ${response.statusCode})",
          backgroundColor: Colors.redAccent,
          colorText: Colors.white,
          margin: EdgeInsets.all(16),
          snackPosition: SnackPosition.BOTTOM,
        );
      }
    } catch (e) {
      Get.snackbar(
        "Error",
        e.toString(),
        backgroundColor: Colors.redAccent,
        colorText: Colors.white,
        margin: EdgeInsets.all(16),
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      isLoading.value = false;
    }
  }
}
