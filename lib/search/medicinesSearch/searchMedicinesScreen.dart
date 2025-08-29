import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:pharmacy/search/medicinesSearch/searchMedicineController.dart';

class Searchmedicinesscreen extends StatelessWidget {
  Searchmedicinesscreen({super.key});
  final Searchmedicinecontroller controller = Get.put(Searchmedicinecontroller());
  final medicinecontroller = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            TextFormField(
              controller: medicinecontroller,
              decoration: InputDecoration(
                hintText: 'Search for a medicine',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              onChanged: controller.searchMedicines,
            ),
            SizedBox(
              height: 10,
            ),
            Expanded(
              child: Obx(() {
                if (controller.isLoading.value) {
                  return Center(child: CircularProgressIndicator());
                }
                if (controller.medicines.isEmpty) {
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
                        "Write to search for a medicine",
                        style: TextStyle(
                            color: Get.isDarkMode ? Colors.grey.shade700 : Colors.grey.shade600),
                      ),
                    ],
                  ));
                }
                return ListView.builder(
                  itemCount: controller.medicines.length,
                  itemBuilder: (context, index) {
                    final med = controller.medicines[index];
                    return Card(
                      color: Theme.of(context).brightness == Brightness.dark
                          ? Colors.grey.shade900
                          : Colors.grey.shade200,
                      elevation: 0,
                      clipBehavior: Clip.antiAlias,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                      margin: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      child: ListTile(
                        subtitle: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(med.tradeName,
                                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                            Text(
                              "Scientific Name: ${med.scientificName}",
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Colors.grey.shade600,
                              ),
                            ),
                            Text("Type: ${med.type} - Dose: ${med.dose}",
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: Colors.grey.shade600,
                                )),
                            Text("Available: ${med.availableQuantity} units",
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: Colors.grey.shade600,
                                )),
                            Text('Price: ${med.sellingPrice}',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: Colors.grey.shade600,
                                ))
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
