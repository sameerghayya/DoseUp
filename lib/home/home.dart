import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pharmacy/Profile/profile.dart';
import 'package:pharmacy/extras/themeData.dart';
import 'package:pharmacy/home/bottomnavigatonbarconttroller.dart';
import 'package:pharmacy/homepage/homepage.dart';
import 'package:pharmacy/login/validationController.dart';
import 'package:pharmacy/setting/setting.dart';

class Home extends StatelessWidget {
  final ValidationController controllers = Get.put(ValidationController());
  final BottomNavigationBarController controller = Get.put(BottomNavigationBarController());
  final List<Widget> pages = [
    Homepage(),
    Setting(),
    Profile(),
  ];
  Home({super.key});
  @override
  Widget build(BuildContext context) {
    return Obx(() => Scaffold(
          body: pages[controller.currentindex.value],
          appBar: AppBar(
            leading: IconButton(
                onPressed: () {
                  Get.toNamed('/Notification');
                },
                icon: Icon(
                  Icons.notifications,
                  size: 30,
                )),
            actions: [
              IconButton(
                onPressed: () {
                  Get.toNamed('/Search');
                },
                icon: Icon(
                  Icons.search,
                  size: 30,
                ),
              ),
            ],
            title: Center(
                child: Text(
              'DoseUp',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 30,
              ),
            )),
          ),
          bottomNavigationBar: NavigationBar(
            indicatorColor:
                Theme.of(context).brightness == Brightness.dark ? mySeedColor1 : mySeedColor2,
            selectedIndex: controller.currentindex.value,
            onDestinationSelected: controller.changetab,
            destinations: [
              NavigationDestination(icon: Icon(Icons.home), label: 'Home'),
              NavigationDestination(icon: const Icon(Icons.settings), label: 'Settings'),
              NavigationDestination(icon: Icon(Icons.person), label: 'Profile'),
            ],
          ),
        ));
  }
}
