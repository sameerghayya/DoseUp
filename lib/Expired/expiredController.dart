import 'dart:convert';
import 'package:get/get.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:pharmacy/Expired/expiredClass.dart';
import 'package:pharmacy/extras/link.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;

class ExpiredMedicineController extends GetxController {
  var expiredMedicines = <ExpiredMedicine>[].obs;
  var isLoading = false.obs;

  Future<void> fetchExpiredMedicines() async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('login_token');

    try {
      isLoading.value = true;
      final response = await http.get(
        Uri.parse('$link/api/expiredMedicinesArchive'),
        headers: {
          'Authorization': 'Bearer $token',
          'Accept': 'application/json',
        },
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        expiredMedicines.value = List<ExpiredMedicine>.from(
          data['expired_batches'].map((e) => ExpiredMedicine.fromJson(e)),
        );
        print(data);
      } else {
        Get.snackbar("Error", "Failed to fetch expired medicines");
      }
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isLoading.value = false;
    }
  }
}
