import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:pharmacy/Purchase/editPurchaseScreen.dart/editPurchaseScreen.dart';
import 'package:pharmacy/Purchase/purchaseDetails/purchaseDetailesController.dart';
import 'package:pharmacy/extras/themeData.dart';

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
                    'Purchase Bill ID:',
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
                          Divider(
                            height: 5,
                          ),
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
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text('Dose:'),
                              Text("${item.dose}"),
                            ],
                          ),
                          Divider(
                            height: 5,
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text('Quantity:'),
                              Text(item.quantityOfBatch.toString()),
                            ],
                          ),
                          Divider(
                            height: 5,
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text('Price:'),
                              Text('${item.purchasePrice}'),
                            ],
                          ),
                          Divider(
                            height: 5,
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text('Expiry:'),
                              Text('${item.expirationDate}'),
                            ],
                          ),
                        ],
                      ),
                    ),
                  )),
              SizedBox(
                height: 40,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  OutlinedButton(
                    onPressed: () {
                      Get.to(() => EditPurchaseScreen(editID: invoice.id));
                    },
                    style: OutlinedButton.styleFrom(
                      backgroundColor: mySeedColor1,
                      side: BorderSide(color: mySeedColor1, width: 2),
                      minimumSize: Size(150, 50),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: Text("Edit",
                        style: TextStyle(
                            color: Colors.white, fontWeight: FontWeight.bold, fontSize: 20)),
                  ),
                  OutlinedButton(
                    onPressed: () {},
                    style: OutlinedButton.styleFrom(
                      minimumSize: Size(150, 50),
                      side: BorderSide(color: Colors.redAccent, width: 2),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: Text(
                      "Delete",
                      style:
                          TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 20),
                    ),
                  )
                ],
              )
            ],
          );
        },
      ),
    );
  }
}
