import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:pharmacy/Suppliers/suppliersControllers.dart';
import 'package:pharmacy/search/supplierSearch/searchController.dart';

class Searchsuppliersscreen extends StatelessWidget {
  Searchsuppliersscreen({super.key});
  final suppliercontroller = TextEditingController();
  final Searchcontroller controller = Get.put(Searchcontroller());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            TextFormField(
              controller: suppliercontroller,
              decoration: InputDecoration(
                hintText: 'Search for a supplier',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              onChanged: controller.searchSuppliers,
            ),
            SizedBox(
              height: 10,
            ),
            Expanded(
              child: Obx(() {
                if (controller.isLoading.value) {
                  return Center(child: CircularProgressIndicator());
                }
                if (controller.suppliers.isEmpty) {
                  return Center(
                      child: Column(
                    children: [
                      SizedBox(
                        height: 20,
                      ),
                      Icon(
                        Icons.search,
                        size: 100,
                        color: Get.isDarkMode ? Colors.grey.shade700 : Colors.grey.shade600,
                      ),
                      Text(
                        "Write to search for a supplier",
                        style: TextStyle(
                            color: Get.isDarkMode ? Colors.grey.shade700 : Colors.grey.shade600),
                      ),
                    ],
                  ));
                }
                return ListView.builder(
                  itemCount: controller.suppliers.length,
                  itemBuilder: (context, index) {
                    final supplier = controller.suppliers[index];
                    return Card(
                      elevation: 0,
                      clipBehavior: Clip.antiAlias,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: ListTile(
                        title: Text(
                          supplier.name,
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        tileColor: Theme.of(context).brightness == Brightness.dark
                            ? Colors.grey.shade900
                            : Colors.grey.shade300,
                        subtitle: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Phone: ${supplier.phone}",
                              style: TextStyle(
                                  color: Colors.grey.shade500, fontWeight: FontWeight.bold),
                            ),
                            Text(
                              "Address: ${supplier.address}",
                              style: TextStyle(
                                  color: Colors.grey.shade500, fontWeight: FontWeight.bold),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                );
              }),
            ),
          ],
        ),
      ),
    );
  }
}
