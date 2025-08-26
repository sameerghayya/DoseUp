import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:pharmacy/Sell/addSell/addSellScreen.dart';
import 'package:pharmacy/homepage/scanner_controller.dart';

class ScannerPage extends StatelessWidget {
  ScannerPage({super.key});
  final ScannerController scannercontroller = Get.put(ScannerController());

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
        controller: scannercontroller.homescanner,
        onDetect: (capture) {
          var code = capture.barcodes.first.rawValue;
          if (code != null) {
            scannercontroller.barcode.value = code;
            print('YOUR CODE IS : ${code}');
          }
          Get.off(() => Addsellscreen(barcode: code));
        },
      ),
    );
  }
}
