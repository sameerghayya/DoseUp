import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:pharmacy/Medicines/medicinesScreen.dart';
import 'package:pharmacy/Purchase/addPurchase/addPurchaseHome.dart';
import 'package:pharmacy/Purchase/addPurchase/addPurchaseNoBarcode/addPurchaseScreen.dart';
import 'package:pharmacy/Purchase/showPurchase/showPurchasesScreen.dart';
import 'package:pharmacy/Sell/showSales/showSellsScreen.dart';
import 'package:pharmacy/Suppliers/showSuppliersScreen.dart';
import 'package:pharmacy/extras/themeData.dart';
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
          padding: EdgeInsets.all(20),
          child: Column(
            children: [
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Homepage',
                  style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Get.isDarkMode ? Colors.white : Colors.black),
                ),
              ),
              Divider(
                height: 15,
                color: mySeedColor1,
                thickness: 4,
              ),
              SizedBox(
                height: 10,
              ),
              Padding(
                padding: EdgeInsets.all(1),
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
                                Get.to(() => Addpurchasehome());
                                break;
                              case 1:
                                print('Medicines Clicked');
                                Get.to(() => MedicinesScreen());
                              case 2:
                                print('Sell Tapped');
                                Get.toNamed('/SannerPage');
                                break;
                              case 3:
                                print('Purchase Bills Tapped');
                                Get.to(() => PurchaseListScreen());
                                break;
                              case 4:
                                print('Selling Bills Tapped');
                                Get.to(() => Showsellsscreen());
                                break;
                              case 5:
                                print('Suppliers Tapped');
                                Get.to(() => Showsuppliersscreen());
                                break;
                            }
                          },
                          child: Material(
                            child: Ink(
                                decoration: BoxDecoration(
                                  color: Theme.of(context).brightness == Brightness.dark
                                      ? Colors.grey.shade900
                                      : Colors.grey.shade200,
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Container(
                                      width: 70,
                                      height: 70,
                                      decoration: BoxDecoration(
                                        color: buttoncolors[index],
                                        shape: BoxShape.circle,
                                      ),
                                      child: Icon(
                                        buttonicons[index],
                                        color: iconcolors[index],
                                        size: 45,
                                      ),
                                    ),
                                    SizedBox(
                                      height: 5,
                                    ),
                                    Text(
                                      buttonlabels[index],
                                      style: TextStyle(
                                        color: Theme.of(context).brightness == Brightness.dark
                                            ? Colors.white
                                            : Colors.black,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 14,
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
          backgroundColor: mySeedColor1,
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
