import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pharmacy/Suppliers/suppliersClass.dart';
import 'package:pharmacy/Suppliers/suppliersControllers.dart';

class EditSupplierSscreen extends StatelessWidget {
  EditSupplierSscreen({
    super.key,
    required this.supplier,
  });
  final controllers = Get.find<Suppliersfetchcontroller>();

  final Suppliers supplier;
  @override
  Widget build(BuildContext context) {
    final TextEditingController newnameController = TextEditingController(text: supplier.name);
    final TextEditingController newphoneController = TextEditingController(text: supplier.phone);
    final TextEditingController newaddressController =
        TextEditingController(text: supplier.address);

    return Scaffold(
      appBar: AppBar(
        title: Text('Edit Supplier'),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: newnameController,
              decoration: InputDecoration(
                labelText: 'Name',
                border: const OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(12)),
                ),
              ),
            ),
            SizedBox(
              height: 12,
            ),
            TextField(
              controller: newphoneController,
              decoration: InputDecoration(
                labelText: 'Phone',
                border: const OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(12)),
                ),
              ),
              keyboardType: TextInputType.phone,
            ),
            SizedBox(
              height: 12,
            ),
            TextField(
              controller: newaddressController,
              decoration: InputDecoration(
                labelText: 'Address',
                border: const OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(12)),
                ),
              ),
            ),
            SizedBox(
              height: 20,
            ),
            Obx(() => MaterialButton(
                  minWidth: double.infinity,
                  height: 50,
                  color: Theme.of(context).brightness == Brightness.dark
                      ? Colors.blue.shade500
                      : Colors.blue.shade100,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12.0),
                  ),
                  onPressed: controllers.isLoading.value
                      ? null
                      : () {
                          String thename = newnameController.text.trim();
                          String thephone = newphoneController.text.trim();
                          String theaddress = newaddressController.text.trim();
                          if (thename.isEmpty) {
                            Get.snackbar('Error', 'Name is required');
                            return;
                          }

                          if (thephone.isEmpty) {
                            Get.snackbar('Error', 'Phone is required');
                            return;
                          }
                          if (theaddress.isEmpty) {
                            Get.snackbar('Error', 'Address is required');
                            return;
                          }
                          if (thephone.length != 10 || !RegExp(r'^[0-9]+$').hasMatch(thephone)) {
                            Get.snackbar(
                              'Validation Error',
                              'Phone number must be exactly 10 digits',
                              backgroundColor: Colors.red,
                              colorText: Colors.white,
                              margin: EdgeInsets.all(16),
                            );
                            return;
                          }
                          controllers.editSupplier(supplier.id, thename, thephone, theaddress);
                        },
                  child: controllers.isLoading.value
                      ? CircularProgressIndicator(color: Colors.white)
                      : Text('Edit Supplier'),
                )),
            SizedBox(
              height: 20,
            ),
          ],
        ),
      ),
    );
  }
}
