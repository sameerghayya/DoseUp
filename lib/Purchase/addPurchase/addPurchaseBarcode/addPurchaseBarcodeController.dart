import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pharmacy/Purchase/addPurchase/addPurchaseHome.dart';
import 'package:pharmacy/Purchase/addPurchase/addPurchaseNoBarcode/addPurchaseScreen.dart';
import 'package:pharmacy/Purchase/purchaseClass.dart';

import 'package:pharmacy/Suppliers/suppliersClass.dart';
import 'package:pharmacy/Suppliers/suppliersControllers.dart';

import 'package:pharmacy/extras/link.dart';
import 'package:pharmacy/home/home.dart';
import 'package:pharmacy/homepage/homepage.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;

class Addpurchasebarcodecontroller extends GetxController {
  final Suppliersfetchcontroller suppliersfetchcontroller = Get.put(Suppliersfetchcontroller());

  var isLoading = false.obs;
  var suppliers = <Suppliers>[].obs;
  final supplierId = RxnInt();
  var batches = <Batches>[].obs;

  @override
  void onInit() {
    super.onInit();
  }

  void setSupplierId(int id) {
    supplierId.value = id;
  }

  void addBatch(Batches batch) {
    batches.add(batch);
  }

  void clearBatches() {
    batches.clear();
  }

  Future<void> sendPurchase() async {
    if (supplierId.value == null || supplierId.value == 0) {
      Get.snackbar("Error", "Supplier is not selected");
      return;
    }
    final purchase = Purchase(
      supplierID: supplierId.value,
      batches: batches,
    );
    isLoading.value = true;
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('login_token');
    try {
      final response = await http.post(
        Uri.parse('$link/api/createPurchaseInvoice'),
        headers: {
          'Authorization': 'Bearer $token',
          'Accept': 'application/json',
          'Content-Type': 'application/json',
        },
        body: jsonEncode(purchase.toJson()),
      );

      if (response.statusCode == 200) {
        clearBatches();
        Get.back();
        Get.snackbar(
          'Success',
          'Purchase submitted successfully',
          titleText: Text("Success", style: TextStyle(fontWeight: FontWeight.bold)),
          messageText: Text("Purchase submitted successfully",
              style: TextStyle(fontWeight: FontWeight.bold)),
          backgroundColor: Colors.green,
          colorText: Colors.black,
          snackPosition: SnackPosition.BOTTOM,
          margin: EdgeInsets.all(16),
        );
      } else if (response.statusCode == 422) {
        print(response.body);
        Get.defaultDialog(
            title: 'Medicine Does not Exist',
            middleText: 'You have to enter it manually. Do you want to Enter it now?',
            confirm: ElevatedButton(
                onPressed: () {
                  Get.off(() => Addpurchasehome(
                        initialIndex: 1,
                      ));
                },
                child: Text('Yes')),
            cancel: ElevatedButton(
                onPressed: () {
                  Get.off(() => Addpurchasehome());
                },
                child: Text('Cancel')));
      } else {
        print(response.body);
        Get.snackbar(
          "Error",
          "Failed: ${response.body}",
          backgroundColor: Colors.redAccent,
          colorText: Colors.white,
          snackPosition: SnackPosition.BOTTOM,
          margin: EdgeInsets.all(16),
        );
        print(response.statusCode);
      }
    } catch (e) {
      print(e);
    } finally {
      isLoading.value = false;
    }
  }
}
