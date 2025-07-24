import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:pharmacy/Purchase/purchaseController.dart';
import 'package:pharmacy/Purchase/purchaseScreen.dart';
import 'package:pharmacy/Suppliers/showSuppliersScreen.dart';
import 'package:pharmacy/homepage/items.dart';
import 'package:pharmacy/login/validation.dart';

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
              Padding(padding: EdgeInsets.only(top: 10, left: 130)),
              Padding(
                padding: EdgeInsets.all(10),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'Homepage',
                    style: TextStyle(
                        fontSize: 18, fontWeight: FontWeight.bold, color: Colors.grey.shade700),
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
                                Get.to(() => Purchasescreen());
                                break;
                              case 1:
                                print('Sell Tapped');
                                break;
                              case 2:
                                print('Purchase Bills Tapped');
                                break;
                              case 3:
                                print('Selling Bills Tapped');
                                break;
                              case 4:
                                print('Suppliers Tapped');
                                Get.to(() => Showsuppliersscreen());
                                break;
                            }
                          },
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
