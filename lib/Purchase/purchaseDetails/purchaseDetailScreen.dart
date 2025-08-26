import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pharmacy/Purchase/editPurchase/editPurchaseScreen.dart';
import 'package:pharmacy/Purchase/purchaseDetails/purchaseDetailesClass.dart';
import 'package:pharmacy/Purchase/purchaseDetails/purchaseDetailesController.dart';
import 'package:pharmacy/Purchase/showPurchase/showPurchasesClass.dart';
import 'package:pharmacy/extras/themeData.dart';

class PurchaseDetailScreen extends StatelessWidget {
  final int purchaseId;
  final ShowPurchases purchaseDetail;
  PurchaseDetailScreen({required this.purchaseId, required this.purchaseDetail});

  final PurchaseDetailController controller = Get.put(PurchaseDetailController());

  @override
  Widget build(BuildContext context) {
    controller.fetchPurchaseDetail(purchaseId);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Purchase Details',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          MaterialButton(
            onPressed: () {
              final detail = controller.purchaseDetail.value!.medicineDetails.first;
              final purchase = controller.purchaseDetail.value!;

              Get.to(() => EditPurchaseScreen(
                    supplierName: purchase.supplier,
                    medicineDetail: detail,
                    purchaseId: purchaseId,
                  ));
            },
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12.0),
            ),
            minWidth: 80,
            child: Text(
              'Edit',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            color: mySeedColor1,
          ),
          IconButton(
              onPressed: () {
                Get.defaultDialog(
                  title: "Delete Supplier",
                  middleText:
                      "Are you sure you want to delete purchase with ID: ${purchaseDetail.id}?",
                  confirm: ElevatedButton(
                    onPressed: () async {
                      Get.back();
                      await controller.deletePurchase(purchaseId);
                    },
                    child: Text(
                      "Yes",
                      style: TextStyle(color: Colors.white),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.redAccent,
                    ),
                  ),
                  cancel: TextButton(
                    onPressed: () => Get.back(),
                    child: Text("Cancel"),
                  ),
                );
              },
              icon: Icon(
                Icons.delete,
                color: Colors.redAccent,
              ))
        ],
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return Center(child: CircularProgressIndicator());
        }

        final detail = controller.purchaseDetail.value;

        if (detail == null) {
          return Center(child: Text("No data found."));
        }

        return Padding(
          padding: const EdgeInsets.all(30.0),
          child: ListView(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("Invoice:", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                  Text("${detail.id}", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                ],
              ),
              Divider(
                height: 20,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("Supplier: ", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                  Text("${detail.supplier}",
                      style: TextStyle(
                        fontSize: 16,
                      )),
                ],
              ),
              Divider(
                height: 20,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("User: ", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                  Text("${detail.user}",
                      style: TextStyle(
                        fontSize: 16,
                      )),
                ],
              ),
              Divider(
                height: 20,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("Date: ", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                  Text("${detail.date}",
                      style: TextStyle(
                        fontSize: 16,
                      )),
                ],
              ),
              Divider(
                height: 20,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("Total Price: ",
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                  Text("${detail.totalPrice}",
                      style: TextStyle(
                        fontSize: 16,
                      )),
                ],
              ),
              SizedBox(
                height: 20,
              ),
              ...detail.medicineDetails.map((med) => Card(
                    child: ListTile(
                      title: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "${med.tradeName} ",
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          Text("(${med.dose})", style: TextStyle(fontWeight: FontWeight.bold)),
                        ],
                      ),
                      subtitle: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        SizedBox(
                          height: 10,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text("Scientific name: "),
                            Text("${med.scientificName}"),
                          ],
                        ),
                        Divider(
                          height: 5,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text("Barcode: "),
                            Text("${med.barcode}"),
                          ],
                        ),
                        Divider(
                          height: 5,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text("Manufacturer: "),
                            Text("${med.manufacturerName}"),
                          ],
                        ),
                        Divider(
                          height: 5,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text("Type: "),
                            Text("${med.type}"),
                          ],
                        ),
                        Divider(
                          height: 5,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text("Batch: "),
                            Text("${med.batchNumber}"),
                          ],
                        ),
                        Divider(
                          height: 5,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text("Quantity: "),
                            Text("${med.quantity}"),
                          ],
                        ),
                        Divider(
                          height: 5,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text("Price: "),
                            Text("${med.purchasePrice}"),
                          ],
                        ),
                        Divider(
                          height: 5,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text("Expires: "),
                            Text("${med.expirationDate}"),
                          ],
                        ),
                      ]),
                    ),
                  ))
            ],
          ),
        );
      }),
    );
  }
}
