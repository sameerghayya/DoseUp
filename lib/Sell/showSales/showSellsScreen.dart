import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pharmacy/Sell/showSales/sellsDeatailsScreen.dart';
import 'package:pharmacy/Sell/showSales/showSellsController.dart';
import 'package:pharmacy/extras/themeData.dart';

class Showsellsscreen extends StatelessWidget {
  final SaleInvoiceController controller = Get.put(SaleInvoiceController());

  @override
  Widget build(BuildContext context) {
    controller.fetchInvoices();

    return Scaffold(
      appBar: AppBar(
          title: Text(
        "Sale Invoices",
        style: TextStyle(fontWeight: FontWeight.bold),
      )),
      body: Obx(() {
        if (controller.isLoading.value) {
          return Center(child: CircularProgressIndicator());
        }

        if (controller.invoices.isEmpty) {
          return Center(child: Text("No invoices found"));
        }

        return ListView.builder(
          itemCount: controller.invoices.length,
          itemBuilder: (context, index) {
            final invoice = controller.invoices[index];
            return Card(
              margin: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              elevation: 0,
              clipBehavior: Clip.antiAlias,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              child: ListTile(
                tileColor: Theme.of(context).brightness == Brightness.dark
                    ? Colors.grey.shade900
                    : Colors.grey.shade300,
                title: Text(
                  'Bill ID: ${invoice.invoiceId}',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'User: ${invoice.user}',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    Text(
                      'Date: ${invoice.date}',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
                trailing: MaterialButton(
                  height: 100,
                  color:
                      Theme.of(context).brightness == Brightness.dark ? mySeedColor1 : mySeedColor1,
                  onPressed: () {
                    Get.to(() => Sellsdeatailsscreen(
                          invoice: invoice,
                        ));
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
