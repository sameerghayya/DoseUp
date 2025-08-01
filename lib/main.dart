import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pharmacy/extras/splashScreen.dart';
import 'package:pharmacy/extras/theme.dart';
import 'package:pharmacy/extras/themeData.dart';
import 'package:pharmacy/home/home.dart';
import 'package:pharmacy/homepage/homepage.dart';
import 'package:pharmacy/homepage/scanner_page.dart';
import 'package:pharmacy/login/loginScreen.dart';
import 'package:pharmacy/login/shared_preferences.dart';
import 'package:pharmacy/notifiaction/notifications_screen.dart';
import 'package:pharmacy/profile/profile.dart';
import 'package:pharmacy/search/search.dart';
import 'package:pharmacy/setting/setting.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  Get.put(ThemeController());
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  final ThemeController themeController = Get.find();
  @override
  Widget build(BuildContext context) {
    return Obx(
      () => GetMaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'DoseUp',
        theme: lightTheme,
        darkTheme: darkTheme,
        themeMode: themeController.isDarkMode.value ? ThemeMode.dark : ThemeMode.light,
        initialRoute: '/Splash',
        getPages: [
          GetPage(name: '/Splash', page: () => Splashscreen()),
          GetPage(
            name: '/LoginScreen',
            page: () => LoginScreen(),
          ),
          GetPage(
            name: '/Home',
            page: () => Home(),
          ),
          GetPage(name: '/HomePage', page: () => Homepage()),
          GetPage(name: '/Home', page: () => Home()),
          GetPage(name: '/SannerPage', page: () => ScannerPage()),
          GetPage(name: '/Notification', page: () => Notifications()),
          GetPage(name: '/Search', page: () => Search()),
          GetPage(name: '/Settings', page: () => Setting()),
          GetPage(name: '/Profile', page: () => Profile()),
        ],
      ),
    );
  }
}
