import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:pharmacy/Medicines/medicinesScreen.dart';
import 'package:pharmacy/Purchase/addPurchase/addPurchaseScreen.dart';
import 'package:pharmacy/Purchase/showPurchase/showPurchasesScreen.dart';
import 'package:pharmacy/Suppliers/showSuppliersScreen.dart';
import 'package:pharmacy/homepage/items.dart';
import 'package:pharmacy/login/validationController.dart';

class Homepage extends StatelessWidget {
  Homepage({super.key});

  final String barcode = '';
  final MobileScannerController barcodecontroller = MobileScannerController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: SingleChildScrollView(
          child: Column(
            children: [
              Padding(
                  padding: EdgeInsets.only(
                top: 10,
              )),
              Padding(
                padding: EdgeInsets.all(18),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Container(
                    padding: EdgeInsets.all(5),
                    decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [Colors.blue.shade800, Colors.black],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius: BorderRadius.circular(10)),
                    child: Text(
                      'Homepage',
                      style:
                          TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white),
                    ),
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsets.all(8),
                child: Container(
                  height: 400,
                  width: 400,
                  child: GridView.builder(
                      itemCount: buttonlabels.length,
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 3,
                        crossAxisSpacing: 12,
                        mainAxisSpacing: 12,
                      ),
                      itemBuilder: (context, index) {
                        return InkWell(
                          onTap: () async {
                            switch (index) {
                              case 0:
                                print('Purchase Tapped');
                                Get.to(() => AddPurchaseScreen());
                                break;
                              case 1:
                                print('Medicines Clicked');
                                Get.to(() => MedicinesScreen());
                              case 2:
                                print('Sell Tapped');
                                break;
                              case 3:
                                print('Purchase Bills Tapped');
                                Get.to(() => PurchaseListScreen());
                                break;
                              case 4:
                                print('Selling Bills Tapped');
                                break;
                              case 5:
                                print('Suppliers Tapped');
                                Get.to(() => Showsuppliersscreen());
                                break;
                            }
                          },
                          child: Material(
                            color: Colors.transparent,
                            child: Ink(
                                decoration: BoxDecoration(
                                  color: buttoncolors[index],
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(
                                      buttonicons[index],
                                      size: 40,
                                    ),
                                    Text(
                                      buttonlabels[index],
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 16,
                                      ),
                                    ),
                                  ],
                                )),
                          ),
                        );
                      }),
                ),
              ),
            ],
          ),
        ),
        floatingActionButton: FloatingActionButton(
          backgroundColor: Colors.blueAccent,
          focusColor: Colors.blueAccent,
          foregroundColor: Colors.blueAccent,
          child: Icon(
            Icons.barcode_reader,
            color: Colors.white,
          ),
          onPressed: () {
            Get.toNamed('/SannerPage');
          },
        ));
  }
}
