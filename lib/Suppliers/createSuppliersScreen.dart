import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pharmacy/Suppliers/suppliersControllers.dart';

class CreateSupplierSscreen extends StatelessWidget {
  CreateSupplierSscreen({super.key});
  final controllers = Get.find<Suppliersfetchcontroller>();
  final TextEditingController nameController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController addressController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Create Supplier'),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: nameController,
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
              controller: phoneController,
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
              controller: addressController,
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
                      : () async {
                          String name = nameController.text.trim();
                          String phone = phoneController.text.trim();
                          String address = addressController.text.trim();
                          if (name.isEmpty) {
                            Get.snackbar('Error', 'Name is required');
                            return;
                          }

                          if (phone.isEmpty) {
                            Get.snackbar('Error', 'Phone is required');
                            return;
                          }
                          if (address.isEmpty) {
                            Get.snackbar('Error', 'Address is required');
                            return;
                          }
                          if (phone.length != 10 || !RegExp(r'^[0-9]+$').hasMatch(phone)) {
                            Get.snackbar(
                              'Validation Error',
                              'Phone number must be exactly 10 digits',
                              backgroundColor: Colors.red,
                              colorText: Colors.white,
                              margin: EdgeInsets.all(16),
                            );
                            return;
                          }
                          await controllers.addSupplier(name, phone, address);
                          nameController.clear();
                          phoneController.clear();
                        },
                  child: controllers.isLoading.value
                      ? CircularProgressIndicator(color: Colors.white)
                      : Text('Add Supplier'),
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
