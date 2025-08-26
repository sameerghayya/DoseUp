import 'dart:math';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:pharmacy/Sell/showSales/showSellsClass.dart';
import 'package:pharmacy/Sell/showSales/showSellsController.dart';
import 'package:pharmacy/Sell/showSales/showSellsScreen.dart';
import 'package:pharmacy/extras/themeData.dart';

class Sellsdeatailsscreen extends StatelessWidget {
  final SaleInvoice invoice;
  Sellsdeatailsscreen({super.key, required this.invoice});
  final SaleInvoiceController controller = Get.find();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Sell Invoice Details',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.all(30),
        child: Column(
          children: [
            SizedBox(
              height: 25,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Invoice: ', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                Text('${invoice.invoiceId}',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              ],
            ),
            Divider(
              height: 20,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('User: ', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                Text('${invoice.user}',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              ],
            ),
            Divider(
              height: 20,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Date: ', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                Text('${invoice.date}',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              ],
            ),
            Divider(
              height: 20,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Total Price: ', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                Text('${invoice.totalPrice}',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              ],
            ),
            Divider(
              height: 20,
            ),
            SizedBox(
              height: 40,
            ),
            Expanded(
              child: ListView.builder(
                itemCount: invoice.items.length,
                itemBuilder: (context, index) {
                  final item = invoice.items[index];
                  return Card(
                    child: ListTile(
                      title: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text('Medicine: ',
                              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                          Text(item.medicine,
                              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                        ],
                      ),
                      subtitle: Column(
                        children: [
                          SizedBox(
                            height: 10,
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text('Batch ID: '),
                              Text('${item.batchId}'),
                            ],
                          ),
                          Divider(
                            height: 5,
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text('Expiration date: '),
                              Text('${item.expirationDate}'),
                            ],
                          ),
                          Divider(
                            height: 5,
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text('Quantity: '),
                              Text('${item.quantity}'),
                            ],
                          ),
                          Divider(
                            height: 5,
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text('Unit price: '),
                              Text('${item.unitPrice}'),
                            ],
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                MaterialButton(
                  minWidth: 100,
                  height: 45,
                  onPressed: () {},
                  color: mySeedColor1,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12.0),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Icon(Icons.edit_outlined),
                      SizedBox(
                        width: 2,
                      ),
                      Text('Edit', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                    ],
                  ),
                ),
                MaterialButton(
                  onPressed: () {
                    Get.defaultDialog(
                      title: 'Delete Invoice? ',
                      middleText: 'This will remove it from sale invoice bills',
                      confirm: ElevatedButton(
                        onPressed: () {
                          controller.deleteInvoice(invoice.invoiceId);
                          Get.off(() => Showsellsscreen());
                        },
                        child: Text(
                          'Delete',
                          style: TextStyle(color: Colors.white),
                        ),
                        style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                      ),
                      cancel: ElevatedButton(
                          onPressed: () {
                            Get.back();
                          },
                          child: Text('Cancel')),
                      confirmTextColor: Colors.red,
                    );
                  },
                  minWidth: 100,
                  height: 45,
                  color: Colors.red.shade600,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12.0),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Icon(Icons.delete_outlined),
                      SizedBox(width: 2),
                      Text(
                        'Delete',
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
