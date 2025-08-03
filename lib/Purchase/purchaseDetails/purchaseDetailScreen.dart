import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:pharmacy/Purchase/purchaseDetails/purchaseDetailesController.dart';

class Purchasedetailscreen extends StatelessWidget {
  Purchasedetailscreen({super.key, required this.purchaseId});
  final int purchaseId;
  final Purchasedetailescontroller controller = Get.put(Purchasedetailescontroller());
  @override
  Widget build(BuildContext context) {
    controller.fetchPurchaseDetail(purchaseId);
    return Scaffold(
      appBar: AppBar(
        title: Text('Purchase Details'),
      ),
      body: Obx(
        () {
          if (controller.isLoading.value) {
            return Center(child: CircularProgressIndicator());
          }

          final invoice = controller.invoice.value;

          if (invoice == null) {
            return Center(child: Text("No details found."));
          }
          return ListView(
            padding: EdgeInsets.all(30),
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Purchase Bill ID: ${invoice.id}',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                  ),
                  Text(
                    '${invoice.id}',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                  ),
                ],
              ),
              Divider(
                height: 10,
              ),
              SizedBox(
                height: 50,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('User:', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  Text(invoice.user,
                      style: TextStyle(
                        fontSize: 18,
                      )),
                ],
              ),
              Divider(
                height: 20,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Supplier:', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  Text(invoice.supplier,
                      style: TextStyle(
                        fontSize: 18,
                      ))
                ],
              ),
              Divider(
                height: 20,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Date:', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  Text(invoice.date,
                      style: TextStyle(
                        fontSize: 18,
                      ))
                ],
              ),
              Divider(
                height: 20,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Total Price:', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  Text(invoice.totalPrice.toString(),
                      style: TextStyle(
                        fontSize: 18,
                      )),
                ],
              ),
              Divider(
                height: 20,
              ),
              SizedBox(height: 16),
              Text('Items:', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              Divider(
                height: 20,
              ),
              ...invoice.items.map((item) => Card(
                    margin: EdgeInsets.symmetric(vertical: 6),
                    child: ListTile(
                      title: Text(item.tradeName,
                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text('Barcode:',
                                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
                              Text('${item.barcode}',
                                  style: TextStyle(
                                    fontSize: 14,
                                  ))
                            ],
                          ),
                          Divider(
                            height: 5,
                          ),
                          Row(
                            children: [
                              Text('Dose: ${item.dose}'),
                            ],
                          ),
                          Row(
                            children: [
                              Text('Quantity: ${item.quantityOfBatch}'),
                            ],
                          ),
                          Row(
                            children: [
                              Text('Price: \$${item.purchasePrice}'),
                            ],
                          ),
                          Row(
                            children: [
                              Text('Batch #: ${item.batchNumber}'),
                            ],
                          ),
                          Row(
                            children: [
                              Text('Expiry: ${item.expirationDate}'),
                            ],
                          ),
                        ],
                      ),
                    ),
                  )),
            ],
          );
        },
      ),
    );
  }
}
