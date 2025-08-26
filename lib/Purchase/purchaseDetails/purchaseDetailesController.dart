import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:pharmacy/Purchase/purchaseDetails/purchaseDetailesClass.dart';
import 'package:pharmacy/Purchase/purchaseDetails/purchaseDetailesClass.dart';
import 'package:pharmacy/Purchase/purchaseDetails/purchaseDetailesClass.dart';
import 'package:pharmacy/Purchase/showPurchase/showPurchaseController.dart';
import 'package:pharmacy/Suppliers/suppliersControllers.dart';
import 'package:pharmacy/extras/link.dart';
import 'package:shared_preferences/shared_preferences.dart';

class PurchaseDetailController extends GetxController {
  final back = Get.find<PurchaseListController>();
  var isLoading = false.obs;
  var purchaseDetail = Rxn<PurchaseDetail>();
  var med = <MedicineDetail>[].obs;
  Future<void> fetchPurchaseDetail(int id) async {
    try {
      isLoading.value = true;

      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString('login_token') ?? '';

      final response = await http.get(
        Uri.parse('$link/api/showSpecificPurchaseInvoiceDetails/$id'),
        headers: {
          'Authorization': 'Bearer $token',
          'Accept': 'application/json',
        },
      );

      if (response.statusCode == 200) {
        final decoded = jsonDecode(response.body);
        final data = decoded['purchase_invoice']['invoice_details'];
        purchaseDetail.value = PurchaseDetail.fromJson(data);
        med.value = purchaseDetail.value!.medicineDetails;
      } else {
        Get.snackbar("Error", "Failed to fetch purchase detail");
      }
    } catch (e) {
      Get.snackbar("Exception", e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> deletePurchase(int id) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString('login_token');
      final reponse = await http.post(
        Uri.parse('$link/api/deleteAnInvoice/$id'),
        headers: {
          'Authorization': 'Bearer $token',
          'Accept': 'application/json',
        },
      );
      if (reponse.statusCode == 200) {
        Get.back();
        Get.snackbar('Deleted', 'Purchase deleted successfully',
            backgroundColor: Colors.green,
            colorText: Colors.white,
            margin: EdgeInsets.all(16),
            snackPosition: SnackPosition.BOTTOM);
        back.fetchInvoices();
      }
    } catch (e) {
      Get.snackbar("Exception", e.toString(),
          colorText: Colors.white,
          margin: EdgeInsets.all(16),
          backgroundColor: Colors.redAccent,
          snackPosition: SnackPosition.BOTTOM);
    }
  }
}
