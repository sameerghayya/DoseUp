import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:pharmacy/login/shared_preferences.dart';

class AuthController extends GetxController {
  void auth() async {
    String? authToken = await getToken();
    if (authToken != null) {
      Get.offNamed('/Home');
    } else {
      Get.offNamed('/LoginScreen');
    }
  }

  @override
  void onInit() async {
    auth();
    super.onInit();
  }
}
