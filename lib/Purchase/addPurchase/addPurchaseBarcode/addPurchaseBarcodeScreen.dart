import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:pharmacy/Purchase/addPurchase/addPurchaseBarcode/addPurchaseBarcodeController.dart';
import 'package:pharmacy/Purchase/addPurchase/addPurchaseBarcode/purchaseScannerController.dart';
import 'package:pharmacy/Purchase/addPurchase/addPurchaseHome.dart';
import 'package:pharmacy/Purchase/purchaseClass.dart';
import 'package:pharmacy/Purchase/addPurchase/addPurchaseNoBarcode/addPurchaseController.dart';
import 'package:pharmacy/Suppliers/suppliersClass.dart';
import 'package:pharmacy/Suppliers/suppliersControllers.dart';
import 'package:pharmacy/extras/themeData.dart';

class Addpurchasebarcodescreen extends StatelessWidget {
  Addpurchasebarcodescreen({super.key, this.barcode});
  final Addpurchasebarcodecontroller purchasecontroller = Get.put(Addpurchasebarcodecontroller());
  final Purchasescannercontroller code = Get.put(Purchasescannercontroller());
  final String? barcode;
  final formKey = GlobalKey<FormState>();
  final expirationDateController = TextEditingController();
  final quantityController = TextEditingController();
  final purchasePriceController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final barcodeController = TextEditingController(text: barcode);
    return PopScope(
      canPop: false,
      child: Scaffold(
          appBar: AppBar(
            title: Text(
              'Add purchase',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          body: Padding(
            padding: EdgeInsets.all(30),
            child: Obx(() {
              if (purchasecontroller.isLoading.value &&
                  purchasecontroller.suppliersfetchcontroller.suppliers.isEmpty) {
                return Center(child: CircularProgressIndicator());
              }
              return Form(
                key: formKey,
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      DropdownSearch<Suppliers>(
                        validator: (v) => v == null ? "Required" : null,
                        items: purchasecontroller.suppliersfetchcontroller.suppliers,
                        selectedItem: purchasecontroller.suppliers
                            .firstWhereOrNull((s) => s.id == purchasecontroller.supplierId.value),
                        itemAsString: (Suppliers s) => s.name,
                        dropdownDecoratorProps: DropDownDecoratorProps(
                          dropdownSearchDecoration: InputDecoration(
                            labelText: "Select Supplier",
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                              borderSide: BorderSide(
                                color: Colors.blue,
                                width: 2,
                              ),
                            ),
                          ),
                        ),
                        popupProps: PopupProps.dialog(
                          fit: FlexFit.loose,
                          dialogProps: DialogProps(
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                            backgroundColor: Theme.of(context).brightness == Brightness.dark
                                ? Colors.grey.shade900
                                : Colors.grey.shade200,
                          ),
                        ),
                        onChanged: (Suppliers? selected) {
                          if (selected != null) {
                            purchasecontroller.setSupplierId(selected.id);
                          }
                        },
                      ),
                      SizedBox(height: 20),
                      TextFormField(
                        controller: barcodeController,
                        enabled: false,
                        decoration: InputDecoration(
                          labelText: "Barcode",
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        validator: (v) => v!.isEmpty ? "Required" : null,
                      ),
                      SizedBox(
                        height: 20,
                      ),
                      TextFormField(
                        controller: quantityController,
                        decoration: InputDecoration(
                          labelText: "Quantity",
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        keyboardType: TextInputType.number,
                        validator: (v) => v!.isEmpty ? "Required" : null,
                      ),
                      SizedBox(
                        height: 12,
                      ),
                      TextFormField(
                        controller: expirationDateController,
                        decoration: InputDecoration(
                          labelText: "Expiration Date (YYYY-MM-DD)",
                          hintText: 'YYYY-MM-DD',
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        validator: (v) => v!.isEmpty ? "Required" : null,
                      ),
                      SizedBox(
                        height: 12,
                      ),
                      TextFormField(
                        controller: purchasePriceController,
                        decoration: InputDecoration(
                          labelText: "Purchase Price",
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        keyboardType: TextInputType.number,
                        validator: (v) => v!.isEmpty ? "Required" : null,
                      ),
                      SizedBox(
                        height: 12,
                      ),
                      Obx(
                        () => MaterialButton(
                          minWidth: double.infinity,
                          height: 50,
                          color: mySeedColor1,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12.0),
                          ),
                          onPressed: purchasecontroller.isLoading.value
                              ? null
                              : () {
                                  if (formKey.currentState!.validate()) {
                                    final batch = Batches(
                                      medicineID: null,
                                      medicinedetails: MedicineDetails(
                                        barcode: barcodeController.text,
                                        scientificNameID: null,
                                        scienteficname: ScienteficName(
                                          name: null,
                                          warnings: null,
                                        ),
                                        tradeName: null,
                                        manufacturerName: null,
                                        type: null,
                                        dose: null,
                                      ),
                                      expirationDate: expirationDateController.text,
                                      quantity: int.parse(quantityController.text),
                                      purchacePrice: double.parse(purchasePriceController.text),
                                    );

                                    purchasecontroller.clearBatches();
                                    purchasecontroller.addBatch(batch);
                                    purchasecontroller.sendPurchase();
                                  }
                                  FocusScope.of(context).unfocus();
                                },
                          child: purchasecontroller.isLoading.value
                              ? CircularProgressIndicator(color: Colors.white)
                              : Text('Submit Purchase'),
                        ),
                      ),
                      SizedBox(
                        height: 20,
                      ),
                      MaterialButton(
                        onPressed: () {
                          Get.off(() => Addpurchasehome());
                        },
                        minWidth: double.infinity,
                        height: 50,
                        color: Theme.of(context).brightness == Brightness.dark
                            ? Colors.grey.shade900
                            : Colors.grey.shade100,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12.0),
                        ),
                        child: Text(
                          'Cancel',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                      )
                    ],
                  ),
                ),
              );
            }),
          )),
    );
  }
}
