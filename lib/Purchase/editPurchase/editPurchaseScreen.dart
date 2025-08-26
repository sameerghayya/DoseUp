import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:pharmacy/Purchase/editPurchase/editPurchaseController.dart';
import 'package:pharmacy/Purchase/purchaseClass.dart';
import 'package:pharmacy/Purchase/addPurchase/addPurchaseNoBarcode/addPurchaseController.dart';
import 'package:pharmacy/Purchase/purchaseDetails/purchaseDetailesClass.dart';
import 'package:pharmacy/Purchase/purchaseDetails/purchaseDetailesController.dart';
import 'package:pharmacy/Purchase/showPurchase/showPurchasesClass.dart';
import 'package:pharmacy/Suppliers/suppliersClass.dart';
import 'package:pharmacy/Suppliers/suppliersControllers.dart';
import 'package:pharmacy/extras/themeData.dart';

class EditPurchaseScreen extends StatelessWidget {
  EditPurchaseScreen(
      {super.key,
      required this.medicineDetail,
      required this.purchaseId,
      required this.supplierName});
  final EditPurchaseController purchasecontroller = Get.put(EditPurchaseController());
  final PurchaseDetailController detailController = Get.find<PurchaseDetailController>();
  final formKey = GlobalKey<FormState>();
  final String supplierName;
  final MedicineDetail medicineDetail;
  final int purchaseId;
  @override
  Widget build(BuildContext context) {
    final scientificNameController = TextEditingController(text: medicineDetail.scientificName);
    final warningsController = TextEditingController();
    final tradeNameController = TextEditingController(text: medicineDetail.tradeName);
    final manufacturerNameController = TextEditingController(text: medicineDetail.manufacturerName);
    final typeController = TextEditingController(text: medicineDetail.type);
    final doseController = TextEditingController(text: medicineDetail.dose);
    final expirationDateController = TextEditingController(text: medicineDetail.expirationDate);
    final quantityController = TextEditingController(text: medicineDetail.quantity.toString());
    final purchasePriceController =
        TextEditingController(text: medicineDetail.purchasePrice.toString());
    final barcodeController = TextEditingController(text: medicineDetail.barcode);

    return Scaffold(
      appBar: AppBar(
        title: Text('Edit Purchase'),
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
                  SizedBox(
                    height: 12,
                  ),
                  DropdownSearch<Suppliers>(
                    items: purchasecontroller.suppliersfetchcontroller.suppliers,
                    selectedItem: purchasecontroller.suppliersfetchcontroller.suppliers
                        .firstWhereOrNull((s) => s.name == supplierName),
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
                  SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: TextFormField(
                          controller: scientificNameController,
                          decoration: InputDecoration(
                            labelText: "Scientific Name",
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                          validator: (v) => v!.isEmpty ? "Required" : null,
                        ),
                      ),
                      SizedBox(
                        width: 20,
                      ),
                      Expanded(
                        child: TextFormField(
                          controller: tradeNameController,
                          decoration: InputDecoration(
                            labelText: "Trade Name",
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                          validator: (v) => v!.isEmpty ? "Required" : null,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 12,
                  ),
                  TextFormField(
                    controller: manufacturerNameController,
                    decoration: InputDecoration(
                      labelText: "Manufacturer",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 12,
                  ),
                  Row(
                    children: [
                      Expanded(
                          child: DropdownSearch<String>(
                        items: [
                          'tablet',
                          'syrup',
                          'injection',
                          'ointment',
                          'cream',
                          'drops',
                        ],
                        selectedItem: typeController.text.isNotEmpty ? typeController.text : null,
                        itemAsString: (type) => type.capitalizeFirst!,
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
                        dropdownDecoratorProps: DropDownDecoratorProps(
                          dropdownSearchDecoration: InputDecoration(
                            labelText: "Type",
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                        ),
                        onChanged: (value) {
                          if (value != null) {
                            typeController.text = value;
                          }
                        },
                        validator: (value) =>
                            value == null || value.isEmpty ? 'Please select a type' : null,
                      )),
                      SizedBox(
                        width: 20,
                      ),
                      Expanded(
                        child: TextFormField(
                          controller: doseController,
                          decoration: InputDecoration(
                            labelText: "Dose",
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 12,
                  ),
                  TextFormField(
                    controller: expirationDateController,
                    decoration: InputDecoration(
                      labelText: "Expiration Date (YYYY-MM-DD)",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    validator: (v) => v!.isEmpty ? "Required" : null,
                  ),
                  SizedBox(
                    height: 12,
                  ),
                  Row(
                    children: [
                      Expanded(
                        child: TextFormField(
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
                      ),
                      SizedBox(
                        width: 20,
                      ),
                      Expanded(
                        child: TextFormField(
                          controller: barcodeController,
                          decoration: InputDecoration(
                            labelText: "Barcode",
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                          keyboardType: TextInputType.number,
                        ),
                      )
                    ],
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
                  TextFormField(
                    controller: warningsController,
                    decoration: InputDecoration(
                      labelText: "Warnings",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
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
                                      name: scientificNameController.text,
                                      warnings: warningsController.text,
                                    ),
                                    tradeName: tradeNameController.text,
                                    manufacturerName: manufacturerNameController.text,
                                    type: typeController.text,
                                    dose: doseController.text,
                                  ),
                                  expirationDate: expirationDateController.text,
                                  quantity: int.parse(quantityController.text),
                                  purchacePrice: double.parse(purchasePriceController.text),
                                );

                                purchasecontroller.clearBatches();
                                purchasecontroller.addBatch(batch);
                                purchasecontroller.updatePurchase(purchaseId);
                              }
                            },
                      child: purchasecontroller.isLoading.value
                          ? CircularProgressIndicator(color: Colors.white)
                          : Text('Update Purchase'),
                    ),
                  ),
                  SizedBox(
                    height: 200,
                  ),
                ],
              ),
            ),
          );
        }),
      ),
    );
  }
}
