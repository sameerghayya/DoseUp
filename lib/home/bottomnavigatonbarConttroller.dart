import 'package:get/get.dart';

class BottomNavigationBarController extends GetxController {
  var currentindex = 0.obs;

  void changetab(int index) {
    currentindex.value = index;
  }
}
