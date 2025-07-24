import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pharmacy/extras/theme.dart';
import 'package:pharmacy/home/home.dart';
import 'package:pharmacy/homepage/homepage.dart';
import 'package:pharmacy/homepage/scanner_page.dart';
import 'package:pharmacy/login/auth_middleware.dart';
import 'package:pharmacy/login/log_in.dart';
import 'package:pharmacy/login/shared_preferences.dart';
import 'package:pharmacy/notifiaction/notifications_screen.dart';
import 'package:pharmacy/profile/profile.dart';
import 'package:pharmacy/search/search.dart';
import 'package:pharmacy/setting/setting.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  Get.put(ThemeController());
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final ThemeController themeController = Get.put(ThemeController());
    return Obx(
      () {
        return GetMaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'DoseUp',
          theme: themeController.isDarkMode.value ? ThemeData.dark() : ThemeData.light(),
          initialRoute: '/LoginScreen',
          getPages: [
            GetPage(
              name: '/LoginScreen',
              page: () => LoginScreen(),
            ),
            GetPage(
              name: '/Home',
              page: () => Home(),
            ),
            GetPage(name: '/HomePage', page: () => Homepage()),
            GetPage(name: '/SannerPage', page: () => ScannerPage()),
            GetPage(name: '/Notification', page: () => Notifications()),
            GetPage(name: '/Search', page: () => Search()),
            GetPage(name: '/Settings', page: () => Setting()),
            GetPage(name: '/Profile', page: () => Profile()),
          ],
        );
      },
    );
  }
}
