import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:pharmacy/Medicines/medicinesClass.dart';
import 'package:pharmacy/extras/themeData.dart';

class MedicineScreenDetails extends StatelessWidget {
  final Medicine medicine;
  MedicineScreenDetails({super.key, required this.medicine});

  @override
  Widget build(BuildContext context) {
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
                  height: 80,
                ),
                Center(
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(40),
                      color: Theme.of(context).brightness == Brightness.dark
                          ? mySeedColor1
                          : mySeedColor2,
                    ),
                    width: 200,
                    height: 50,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'Price:',
                          style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 25,
                              color: Theme.of(context).brightness == Brightness.dark
                                  ? Colors.white
                                  : Colors.white),
                        ),
                        SizedBox(
                          width: 20,
                        ),
                        Text(
                          medicine.sellingPrice.toString(),
                          style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 30,
                              color: Theme.of(context).brightness == Brightness.dark
                                  ? Colors.white
                                  : Colors.white),
                        ),
                      ],
                    ),
                  ),
                )
              ],
            )
          ],
        ));
  }
}
