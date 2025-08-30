import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pharmacy/Medicines/medicineScreenDetails.dart';
import 'package:pharmacy/Medicines/medicinesController.dart';
import 'package:pharmacy/extras/themeData.dart';

class MedicinesScreen extends StatelessWidget {
  final MedicineController controller = Get.put(MedicineController());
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
                      controller.searchMedicines(value);
                    }
                  },
                )
              : Text(
                  'All Medicines',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),
        ),
        actions: [
          Obx(
            () => isSearching.value
                ? IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: () {
                      searchController.clear();
                      isSearching.value = false;
                      controller.fetchMedicines();
                    },
                  )
                : IconButton(
                    icon: const Icon(Icons.search),
                    onPressed: () {
                      isSearching.value = true;
                    },
                  ),
          ),
        ],
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return Center(child: CircularProgressIndicator());
        }

        if (controller.medicines.isEmpty) {
          return Center(child: Text('No medicines found.'));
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
                trailing: MaterialButton(
                  height: 100,
                  color:
                      Theme.of(context).brightness == Brightness.dark ? mySeedColor1 : mySeedColor1,
                  onPressed: () {
                    Get.to(() => MedicineScreenDetails(medicine: med));
                  },
                  child: Icon(
                    Icons.arrow_circle_right_outlined,
                    color: Colors.white,
                    size: 30,
                  ),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                  padding: EdgeInsets.zero,
                  elevation: 2,
                ),
              ),
            );
          },
        );
      }),
    );
  }
}
