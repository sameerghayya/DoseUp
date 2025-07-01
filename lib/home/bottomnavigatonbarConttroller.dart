import 'package:get/get.dart';

class BottomNavigationBarController extends GetxController {
  RxInt currentindex = 0.obs;

  void changetab(int index) {
    currentindex.value = index;
  }
}
