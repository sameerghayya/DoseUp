import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:get/get.dart';
import 'package:pharmacy/Suppliers/createSuppliersScreen.dart';
import 'package:pharmacy/Suppliers/editSupplierScreen.dart';
import 'package:pharmacy/Suppliers/suppliersClass.dart';
import 'package:pharmacy/Suppliers/suppliersControllers.dart';
import 'package:pharmacy/extras/theme.dart';
import 'package:pharmacy/extras/themeData.dart';

class Showsuppliersscreen extends StatelessWidget {
  Showsuppliersscreen({super.key});
  final Suppliersfetchcontroller controller = Get.put(Suppliersfetchcontroller());
  final isSearching = false.obs;
  final searchController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Obx(
          () => isSearching.value
              ? TextField(
                  controller: searchController,
                  autofocus: true,
                  decoration: InputDecoration(
                    hintText: 'Search suppliers...',
                    border: InputBorder.none,
                  ),
                  onSubmitted: (value) {
                    if (value.isNotEmpty) {
                      controller.searchSuppliers(value);
                    }
                  },
                )
              : Text(
                  'Suppliers',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),
        ),
        actions: [
          Obx(() => isSearching.value
              ? IconButton(
                  icon: const Icon(Icons.close),
                  onPressed: () {
                    searchController.clear();
                    isSearching.value = false;
                    controller.fetchSuppliers();
                  },
                )
              : IconButton(
                  icon: const Icon(Icons.search),
                  onPressed: () {
                    isSearching.value = true;
                  },
                )),
          IconButton(
            icon: Icon(Icons.add),
            color: Theme.of(context).brightness == Brightness.dark ? Colors.white : Colors.black,
            onPressed: () {
              Get.to(() => CreateSupplierSscreen());
            },
          ),
          IconButton(
            icon: Icon(Icons.refresh),
            color: Theme.of(context).brightness == Brightness.dark ? Colors.white : Colors.black,
            onPressed: () {
              controller.fetchSuppliers();
            },
          ),
        ],
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return Center(child: CircularProgressIndicator());
        }

        if (controller.suppliers.isEmpty) {
          Future.delayed(Duration(milliseconds: 30));
          return Center(child: Text("No suppliers found."));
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
              margin: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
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
                      'ID: ${supplier.id.toString()}',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    Text(
                      "Phone: ${supplier.phone}",
                      style: TextStyle(color: Colors.grey.shade500, fontWeight: FontWeight.bold),
                    ),
                    Text(
                      "Date: ${supplier.createdAt}",
                      style: TextStyle(color: Colors.grey.shade500, fontWeight: FontWeight.bold),
                    ),
                    Text(
                      "Address: ${supplier.address}",
                      style: TextStyle(color: Colors.grey.shade500, fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
                trailing: Container(
                  width: 120,
                  child: Row(
                    children: [
                      Expanded(
                        child: MaterialButton(
                          height: 50,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12.0),
                          ),
                          color: mySeedColor1,
                          onPressed: () {
                            Get.to(() => EditSupplierSscreen(supplier: supplier));
                          },
                          child: Text(
                            'Edit',
                            style: TextStyle(color: Colors.white),
                          ),
                        ),
                      ),
                      Expanded(
                        child: MaterialButton(
                          child: Icon(
                            Icons.delete,
                            color: Colors.red,
                            size: 35,
                          ),
                          onPressed: () {
                            Get.closeAllSnackbars();
                            Get.defaultDialog(
                              title: "Delete Supplier",
                              middleText: "Are you sure you want to delete ${supplier.name}?",
                              confirm: ElevatedButton(
                                onPressed: () async {
                                  Get.back();
                                  await controller.deleteSupplier(supplier.id);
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
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      }),
    );
  }
}
