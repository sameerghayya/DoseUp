import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pharmacy/Sell/addSell/addSellClass.dart';
import 'package:pharmacy/extras/link.dart';
import 'package:pharmacy/homepage/scanner_controller.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;

class Addsellcontroller extends GetxController {
  final ScannerController sellscanner = Get.put(ScannerController());
  var isLoading = false.obs;

  Future<void> addSells(String barcode, int quantity, {int? batchId}) async {
    isLoading.value = true;
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('login_token');
    final body = {
      "medicines": [Medicine(barcode: barcode, quantity: quantity, batchId: batchId).toJson()]
    };
    try {
      final response = await http.post(
        Uri.parse('$link/api/createSaleInvoice'),
        headers: {
          'Authorization': 'Bearer $token',
          'Accept': 'application/json',
          'Content-Type': 'application/json',
        },
        body: jsonEncode(body),
      );
      if (response.statusCode == 200) {
        Get.back();
        Get.snackbar(
          "Success",
          "Sell submitted successfully",
          backgroundColor: Colors.greenAccent,
          colorText: Colors.black,
          snackPosition: SnackPosition.BOTTOM,
          margin: EdgeInsets.all(16),
        );
      } else if (response.statusCode == 422) {
        Get.snackbar(
          "No available units",
          "You need to purchase new units of this mediicine",
          backgroundColor: Colors.redAccent,
          colorText: Colors.white,
          snackPosition: SnackPosition.BOTTOM,
          margin: EdgeInsets.all(16),
        );
      } else {
        print('${response.statusCode}: ${response.body}');
        Get.snackbar(
          "Error",
          "Failed: ${response.body}",
          backgroundColor: Colors.redAccent,
          colorText: Colors.white,
          snackPosition: SnackPosition.BOTTOM,
          margin: EdgeInsets.all(16),
        );
      }
    } catch (e) {
      print(e);
    } finally {
      isLoading.value = false;
    }
  }
}
