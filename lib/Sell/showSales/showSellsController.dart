import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:pharmacy/Sell/showSales/showSellsClass.dart';
import 'package:pharmacy/extras/link.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SaleInvoiceController extends GetxController {
  var invoices = <SaleInvoice>[].obs;
  var isLoading = false.obs;

  Future<void> fetchInvoices() async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('login_token');

    try {
      isLoading.value = true;
      final response = await http.get(
        Uri.parse("$link/api/showAllSaleInvoices"),
        headers: {
          'Authorization': 'Bearer $token',
          'Accept': 'application/json',
        },
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final List<dynamic> list = data["sale_invoices"];
        invoices.value = list.map((e) => SaleInvoice.fromJson(e)).toList();
      } else {
        print('${response.statusCode}: ${response.body}');
        Get.snackbar("Error", "Failed to load invoices");
      }
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> deleteInvoice(int invoiceID) async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('login_token');
    try {
      isLoading.value = true;
      final Response =
          await http.post(Uri.parse('$link/api/deleteSaleInvoice/$invoiceID'), headers: {
        'Authorization': 'Bearer $token',
        'Accept': 'application/json',
      });
      if (Response.statusCode == 200) {
        Get.snackbar(
          "Success",
          "Sell invoice deleted successfully",
          backgroundColor: Colors.greenAccent,
          colorText: Colors.black,
          snackPosition: SnackPosition.BOTTOM,
          margin: EdgeInsets.all(16),
        );
      } else {
        print(Response.body);
        Get.snackbar(
          "Faild",
          "Can't delete invoice",
          backgroundColor: Colors.greenAccent,
          colorText: Colors.black,
          snackPosition: SnackPosition.BOTTOM,
          margin: EdgeInsets.all(16),
        );
      }
    } catch (e) {
      print(e);
    }
  }
}
