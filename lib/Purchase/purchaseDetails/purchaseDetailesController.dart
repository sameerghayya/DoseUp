import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:get/get.dart';
import 'package:pharmacy/Purchase/showPurchase/showPurchasesClass.dart';
import 'package:pharmacy/extras/link.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Purchasedetailescontroller extends GetxController {
  var isLoading = false.obs;
  var invoice = Rxn<ShowPurchases>();

  Future<void> fetchPurchaseDetail(int id) async {
    isLoading.value = true;
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('login_token');

    try {
      final response = await http.get(
        Uri.parse('$link/api/showSpecificPurchaseInvoiceDetails/$id'),
        headers: {
          'Authorization': 'Bearer $token',
          'Accept': 'application/json',
        },
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final detail = data['purchase_invoice']['invoice_details'];
        final ShowPurchases parsed = ShowPurchases(
          id: detail['id'],
          user: detail['user'],
          supplier: detail['supplier'],
          invoiceNumber: detail['invoice_number'],
          date: detail['date'],
          totalPrice: (detail['total_price'] as num).toDouble(),
          items: List<Showpurchasesitem>.from(
            detail['medicine_details'].map((e) => Showpurchasesitem(
                  medicineId: e['medicine_id'],
                  barcode: e['barcode'],
                  tradeName: e['trade_name'],
                  dose: e['dose'],
                  quantityOfMedicine: null, // not present in this endpoint
                  batchId: e['batch_id'],
                  batchNumber: e['batch_number'],
                  quantityOfBatch: e['quantity'],
                  purchasePrice: (e['purchase_price'] as num).toDouble(),
                  expirationDate: e['expiration_date'],
                )),
          ),
        );

        invoice.value = parsed;
      } else {
        print(response.body);
        Get.snackbar("Error", "Failed to load invoice details.");
      }
    } catch (e) {
      Get.snackbar("Exception", e.toString());
    } finally {
      isLoading.value = false;
    }
  }
}
