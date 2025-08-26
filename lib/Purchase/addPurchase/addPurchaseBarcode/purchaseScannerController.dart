import 'package:get/get.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

class Purchasescannercontroller extends GetxController {
  final barcode = ''.obs;
  final MobileScannerController scanners = MobileScannerController();

  void toggleFlash() {
    scanners.toggleTorch();
  }
}
