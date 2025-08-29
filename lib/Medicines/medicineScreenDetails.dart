import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:pharmacy/Medicines/alternativeMedicineController.dart';
import 'package:pharmacy/Medicines/medicinesClass.dart';
import 'package:pharmacy/extras/themeData.dart';

class MedicineScreenDetails extends StatelessWidget {
  final Medicine medicine;
  final Alternativemedicinecontroller altcontroller = Get.put(Alternativemedicinecontroller());
  MedicineScreenDetails({super.key, required this.medicine});

  @override
  Widget build(BuildContext context) {
    altcontroller.alternatives(medicine.barcode);
    return Scaffold(
        appBar: AppBar(
          title: Text(
            'Medicine Details',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
        ),
        body: ListView(
          padding: EdgeInsets.all(30),
          children: [
            Text(
              'Trade Name',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            Text(medicine.tradeName,
                style: TextStyle(
                  fontSize: 20,
                )),
            Divider(
              height: 30,
            ),
            SizedBox(
              height: 40,
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Scientific Name',
                        style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                    Text(
                      medicine.scientificName,
                      style: TextStyle(fontSize: 18),
                    ),
                  ],
                ),
                Divider(
                  height: 20,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Barcode', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                    Text(
                      medicine.barcode,
                      style: TextStyle(fontSize: 18),
                    ),
                  ],
                ),
                Divider(
                  height: 20,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Manufacturer Name',
                        style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                    Text(
                      medicine.manufacturerName,
                      style: TextStyle(fontSize: 18),
                    ),
                  ],
                ),
                Divider(
                  height: 20,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Type', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                    Text(
                      medicine.type,
                      style: TextStyle(fontSize: 18),
                    ),
                  ],
                ),
                Divider(
                  height: 20,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Dose', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                    Text(
                      medicine.dose,
                      style: TextStyle(fontSize: 18),
                    ),
                  ],
                ),
                Divider(
                  height: 20,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Available Quantitiy',
                        style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                    Text(
                      medicine.availableQuantity.toString(),
                      style: TextStyle(fontSize: 18),
                    ),
                  ],
                ),
                Divider(
                  height: 20,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Price', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                    Text(
                      medicine.sellingPrice.toString(),
                      style: TextStyle(fontSize: 18),
                    ),
                  ],
                ),
                Divider(
                  height: 20,
                ),
                Text('Warnings', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                SizedBox(
                  height: 5,
                ),
                Container(
                    height: 80,
                    width: 510,
                    decoration: BoxDecoration(
                        color: Theme.of(context).brightness == Brightness.dark
                            ? Colors.grey.shade900
                            : Colors.grey.shade200,
                        borderRadius: BorderRadius.circular(10)),
                    child: Padding(
                      padding: const EdgeInsets.all(8),
                      child: Text(medicine.scientificNameWarnings),
                    )),
                SizedBox(
                  height: 20,
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Alternatives',
                        style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                    SizedBox(
                      height: 20,
                    ),
                    Obx(() {
                      if (altcontroller.isLoading.value) {
                        return const Center(child: CircularProgressIndicator());
                      }
                      if (altcontroller.medicines.isEmpty) {
                        return Center(
                          child: Text(
                            "No alternatives found",
                            style: TextStyle(color: Colors.grey),
                          ),
                        );
                      }
                      return ListView.builder(
                        shrinkWrap: true,
                        physics: NeverScrollableScrollPhysics(),
                        itemCount: altcontroller.medicines.length,
                        itemBuilder: (context, index) {
                          final Medicine med = altcontroller.medicines[index];
                          return Card(
                            margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: ListTile(
                              title: Text(
                                med.tradeName,
                                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                              ),
                              subtitle: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text("Scientific: ${med.scientificName}"),
                                  Text("Type: ${med.type}  - Dose: ${med.dose}"),
                                  Text("Available: ${med.availableQuantity} units"),
                                  Text("Price: ${med.sellingPrice}"),
                                ],
                              ),
                            ),
                          );
                        },
                      );
                    }),
                  ],
                )
              ],
            ),
          ],
        ));
  }
}
