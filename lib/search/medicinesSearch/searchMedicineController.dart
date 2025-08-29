import 'dart:convert';

import 'package:get/get.dart';
import 'package:pharmacy/Medicines/medicinesClass.dart';
import 'package:pharmacy/extras/link.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;

class Searchmedicinecontroller extends GetxController {
  var medicines = <Medicine>[].obs;
  var isLoading = false.obs;

  Future<void> searchMedicines(String query) async {
    if (query.isEmpty) {
      medicines.clear();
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

        final List<dynamic> medicineList = data['medicines'];

        medicines.value = medicineList.map((e) => Medicine.fromJson(e)).toList();
      } else {
        print(response.body);
      }
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isLoading.value = false;
    }
  }
}
