import 'package:get/get.dart';

class BottomNavigationBarController extends GetxController {
  RxInt currentindex = 0.obs;

  get scannedCode => null;

  void changetab(int index) {
    currentindex.value = index;
  }
}
