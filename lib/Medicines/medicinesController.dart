import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

import 'package:pharmacy/Medicines/medicinesClass.dart';
import 'package:pharmacy/extras/link.dart';
import 'package:shared_preferences/shared_preferences.dart';

class MedicineController extends GetxController {
  var medicines = <Medicine>[].obs;
  var isLoading = false.obs;

  @override
  void onInit() {
    fetchMedicines();
    super.onInit();
  }

  void fetchMedicines() async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('login_token');
    try {
      isLoading.value = true;
      final response = await http.get(Uri.parse('$link/api/getAllMedicine'), headers: {
        'authorization': 'Bearer $token',
        'Accept': 'application/json',
      });
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final List<dynamic> medicineList = data['medicine'];
        medicines.value = medicineList.map((e) => Medicine.fromJson(e)).toList();
      } else {
        Get.snackbar("Error", "Failed to fetch medicines",
            backgroundColor: Colors.redAccent,
            colorText: Colors.white,
            margin: EdgeInsets.all(16),
            snackPosition: SnackPosition.BOTTOM);
      }
    } catch (e) {
      Get.snackbar("Error", e.toString(),
          backgroundColor: Colors.redAccent,
          colorText: Colors.black,
          margin: EdgeInsets.all(16),
          snackPosition: SnackPosition.BOTTOM);
    } finally {
      isLoading.value = false;
    }
  }

  void searchMedicines(String query) async {
    if (query.trim().isEmpty) {
      fetchMedicines(); // fallback to full list
      return;
    }
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('login_token');

    try {
      isLoading.value = true;
      final response =
          await http.get(Uri.parse('$link/api/searchForMedicine?search=$query'), headers: {
        'Authorization': 'Bearer $token',
        'Accept': 'application/json',
      });

      if (response.statusCode == 200) {
        final data = json.decode(response.body);

        // ✅ The correct key is "medicines"
        final List<dynamic> medicineList = data['medicines'];

        medicines.value = medicineList.map((e) => Medicine.fromJson(e)).toList();
      } else {
        Get.snackbar("Error", "Search failed with status ${response.statusCode}");
      }
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isLoading.value = false;
    }
  }
}
