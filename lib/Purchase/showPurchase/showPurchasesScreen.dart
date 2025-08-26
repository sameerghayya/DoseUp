import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:pharmacy/Purchase/purchaseDetails/purchaseDetailScreen.dart';
import 'package:pharmacy/Purchase/showPurchase/showPurchaseController.dart';
import 'package:pharmacy/extras/themeData.dart';

class PurchaseListScreen extends StatelessWidget {
  final controller = Get.put(PurchaseListController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'All Purchases',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.refresh),
            color: Theme.of(context).brightness == Brightness.dark ? Colors.white : Colors.black,
            onPressed: () {
              controller.fetchInvoices();
            },
          ),
        ],
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return Center(child: CircularProgressIndicator());
        }

        if (controller.invoices.isEmpty) {
          return Center(child: Text("No purchases found."));
        }
        return ListView.builder(
          itemCount: controller.invoices.length,
          itemBuilder: (context, index) {
            final purchase = controller.invoices[index];
            return Card(
              margin: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              elevation: 0,
              clipBehavior: Clip.antiAlias,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              child: ListTile(
                onTap: () {
                  Get.to(() =>
                      PurchaseDetailScreen(purchaseDetail: purchase, purchaseId: purchase.id));
                },
                title: Text(
                  'ID: ${purchase.id}',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                tileColor: Theme.of(context).brightness == Brightness.dark
                    ? Colors.grey.shade900
                    : Colors.grey.shade300,
                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'User: ${purchase.user}',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    Text(
                      'Supplier: ${purchase.supplier}',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    Text(
                      'Total Price: ${purchase.totalPrice}',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
                trailing: MaterialButton(
                  height: 100,
                  color:
                      Theme.of(context).brightness == Brightness.dark ? mySeedColor1 : mySeedColor1,
                  onPressed: () {
                    Get.to(() =>
                        PurchaseDetailScreen(purchaseDetail: purchase, purchaseId: purchase.id));
                  },
                  child: Icon(
                    Icons.arrow_circle_right_outlined,
                    color: Colors.white,
                    size: 30,
                  ),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                  padding: EdgeInsets.zero,
                  elevation: 2,
                ),
              ),
            );
          },
        );
      }),
    );
  }
}
