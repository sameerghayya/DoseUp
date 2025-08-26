// edit_purchase_controller.dart
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:pharmacy/Purchase/purchaseClass.dart';
import 'package:pharmacy/Purchase/purchaseDetails/purchaseDetailesClass.dart';
import 'package:pharmacy/Suppliers/suppliersClass.dart';
import 'package:pharmacy/Suppliers/suppliersControllers.dart';
import 'package:pharmacy/extras/link.dart';
import 'package:shared_preferences/shared_preferences.dart';

class EditPurchaseController extends GetxController {
  final Suppliersfetchcontroller suppliersfetchcontroller = Get.put(Suppliersfetchcontroller());
  final isLoading = false.obs;

  var suppliers = <Suppliers>[].obs;
  final supplierId = RxnInt();
  final batches = <Batches>[].obs;

  void setSupplierId(int id) {
    supplierId.value = id;
  }

  void addBatch(Batches batch) {
    batches.add(batch);
  }

  void clearBatches() {
    batches.clear();
  }

  Future<void> updatePurchase(int purchaseId) async {
    if (supplierId.value == null || supplierId.value == 0) {
      Get.snackbar("Error", "Supplier is not selected");
      return;
    }
    isLoading.value = true;
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('login_token');

    final purchase = Purchase(
      supplierID: supplierId.value,
      batches: batches,
    );

    final response = await http.post(
      Uri.parse('$link/api/editPurchaseInvoice/$purchaseId'),
      headers: {
        'Authorization': 'Bearer $token',
        'Accept': 'application/json',
        'Content-Type': 'application/json',
      },
      body: jsonEncode(purchase.toJson()),
    );

    if (response.statusCode == 200) {
      Get.snackbar("Success", "Purchase updated successfully");
    } else {
      Get.snackbar("Error", "Failed to update purchase: ${response.body}");
    }

    isLoading.value = false;
  }
}
