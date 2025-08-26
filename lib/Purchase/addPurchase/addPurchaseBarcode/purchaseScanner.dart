import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:pharmacy/Purchase/addPurchase/addPurchaseBarcode/addPurchaseBarcodeScreen.dart';
import 'package:pharmacy/Purchase/addPurchase/addPurchaseBarcode/purchaseScannerController.dart';
import 'package:pharmacy/homepage/scanner_controller.dart';

class Purchasescanner extends StatelessWidget {
  Purchasescanner({super.key});
  final Purchasescannercontroller scannercontroller = Get.put(Purchasescannercontroller());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          IconButton(
              onPressed: () {
                scannercontroller.toggleFlash();
              },
              icon: Icon(Icons.flashlight_on_outlined))
        ],
      ),
      body: MobileScanner(
        controller: scannercontroller.scanners,
        onDetect: (capture) {
          var code = capture.barcodes.first.rawValue;
          if (code != null) {
            scannercontroller.barcode.value = code;
            print('YOUR CODE IS : ${code}');
          }
          Get.off(() => Addpurchasebarcodescreen(barcode: code));
        },
      ),
    );
  }
}
