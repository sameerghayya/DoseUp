import 'package:get/get.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

class ScannerController extends GetxController {
  final barcode = ''.obs;
  final MobileScannerController homescanner = MobileScannerController();

  void toggleFlash() {
    homescanner.toggleTorch();
  }
}
