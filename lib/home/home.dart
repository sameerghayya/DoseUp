import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart';
import 'package:pharmacy/Profile/profile.dart';
import 'package:pharmacy/home/bottomnavigatonbarConttroller.dart';
import 'package:pharmacy/homepage/homepage.dart';
import 'package:pharmacy/notifiaction/notifications_screen.dart';
import 'package:pharmacy/search/search.dart';
import 'package:pharmacy/setting/setting.dart';

class Home extends StatelessWidget {
  final BottomNavigationBarController controller = Get.put(BottomNavigationBarController());
  final List<Widget> pages = [
    Homepage(),
    Setting(),
    Profile(),
  ];
  Home({super.key});
  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Scaffold(
        appBar: AppBar(
          leading: IconButton(
              onPressed: () {
                Get.to(Notifications());
              },
              icon: Icon(
                Icons.notifications,
                size: 30,
              )),
          actions: [
            IconButton(
              onPressed: () {
                Get.to(Search());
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
        bottomNavigationBar: BottomNavigationBar(
            currentIndex: controller.currentindex.value,
            onTap: controller.changetab,
            backgroundColor: Colors.grey.shade100,
            selectedItemColor: Colors.blue,
            items: [
              BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
              BottomNavigationBarItem(icon: Icon(Icons.settings), label: 'Setting'),
              BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
            ]),
        body: Container(
          child: pages.elementAt(controller.currentindex.value),
        ),
      ),
    );
  }
}
