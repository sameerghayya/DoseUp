import 'dart:ffi';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:pharmacy/Purchase/addPurchase/addPurchaseBarcode/purchaseScanner.dart';
import 'package:pharmacy/extras/themeData.dart';

class AddHomepurchasebarcodescreen extends StatelessWidget {
  AddHomepurchasebarcodescreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: EdgeInsets.all(15),
              width: 200,
              height: 200,
              decoration: BoxDecoration(
                gradient: LinearGradient(colors: [mySeedColor1, Colors.purple]),
                shape: BoxShape.circle,
              ),
              child: Container(
                width: 100,
                height: 100,
                decoration: BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                ),
                child: IconButton(
                  highlightColor: Colors.purple.shade100,
                  onPressed: () {
                    Get.to(() => Purchasescanner());
                  },
                  icon: Icon(
                    size: 100,
                    Icons.barcode_reader,
                    color: mySeedColor1,
                  ),
                ),
              ),
            ),
            SizedBox(
              height: 30,
            ),
            Container(
              height: 30,
              width: 220,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Center(
                child: Text(
                  'Tap to Purchase using barcode',
                  style: TextStyle(color: mySeedColor1, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
