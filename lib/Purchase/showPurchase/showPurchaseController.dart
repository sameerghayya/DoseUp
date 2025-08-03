import 'dart:convert';
import 'package:get/get.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:http/http.dart' as http;
import 'package:pharmacy/Purchase/showPurchase/showPurchasesClass.dart';
import 'package:pharmacy/extras/link.dart';
import 'package:shared_preferences/shared_preferences.dart';

class PurchaseListController extends GetxController {
  var isLoading = false.obs;
  var invoices = <ShowPurchases>[].obs;
  @override
  @override
  void onInit() async {
    fetchInvoices();
    super.onInit();
  }

  Future<void> fetchInvoices() async {
    isLoading.value = true;
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('login_token');

    try {
      final response = await http.get(
        Uri.parse('$link/api/showAllPurchaseInvoices'),
        headers: {
          'Authorization': 'Bearer $token',
          'Accept': 'application/json',
        },
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final List rawInvoices = data['purchase_invoices'];
        invoices.value = rawInvoices.map((i) => ShowPurchases.fromJson(i)).toList();
      } else {
        Get.snackbar("Error", "Failed to fetch invoices");
      }
    } catch (e) {
      Get.snackbar("Error", "Exception: $e");
    } finally {
      isLoading.value = false;
    }
  }
}
