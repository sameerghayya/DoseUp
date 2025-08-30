import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pharmacy/extras/themeData.dart';
import 'package:pharmacy/login/validationController.dart';
import 'package:pharmacy/main.dart';
import 'package:pharmacy/extras/theme.dart';
import 'package:pharmacy/login/loginScreen.dart';

import 'package:pharmacy/login/shared_preferences.dart';
import 'package:pharmacy/setting/About.dart';
import 'package:pharmacy/setting/logout.dart';

class Setting extends StatelessWidget {
  final ThemeController controller = Get.find();
  final ValidationController valid = Get.find<ValidationController>();
  final LogoutController loggedout = Get.put(LogoutController());
  Setting({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Setting',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(30),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
                width: 350,
                decoration: BoxDecoration(borderRadius: BorderRadius.circular(30)),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    MaterialButton(
                      minWidth: double.infinity,
                      height: 80,
                      elevation: 0,
                      color: Theme.of(context).brightness == Brightness.dark
                          ? Colors.grey.shade900
                          : Colors.grey.shade200,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12.0),
                      ),
                      onPressed: () {
                        Get.defaultDialog(
                          title: 'Choose Theme',
                          content: Column(
                            children: [
                              MaterialButton(
                                onPressed: () {
                                  controller.setLightMode();
                                  Future.delayed(Duration(seconds: 5));
                                  Get.back();
                                },
                                highlightColor: Colors.transparent,
                                splashColor: Colors.grey.shade500,
                                elevation: 0,
                                highlightElevation: 0,
                                minWidth: double.maxFinite,
                                height: 50,
                                color: Theme.of(context).brightness == Brightness.dark
                                    ? Colors.grey.shade900
                                    : Colors.grey.shade200,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12.0),
                                ),
                                child: Text(
                                  'Light Mode',
                                  style: TextStyle(
                                    color: Theme.of(context).brightness == Brightness.dark
                                        ? Colors.white
                                        : Colors.black,
                                  ),
                                ),
                              ),
                              SizedBox(height: 20),
                              MaterialButton(
                                onPressed: () {
                                  controller.setDarkMode();
                                  Future.delayed(Duration(seconds: 5));
                                  Get.back();
                                },
                                highlightColor: Colors.transparent,
                                splashColor: Colors.grey.shade500,
                                minWidth: double.maxFinite,
                                elevation: 0,
                                highlightElevation: 0,
                                height: 50,
                                color: Theme.of(context).brightness == Brightness.dark
                                    ? Colors.grey.shade900
                                    : Colors.grey.shade200,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12.0),
                                ),
                                child: Text(
                                  'Dark Mode',
                                  style: TextStyle(
                                    color: Theme.of(context).brightness == Brightness.dark
                                        ? Colors.white
                                        : Colors.black,
                                  ),
                                ),
                              ),
                              SizedBox(height: 20),
                              MaterialButton(
                                onPressed: () {
                                  Get.back();
                                },
                                splashColor: Colors.grey.shade500,
                                elevation: 0,
                                color: Theme.of(context).brightness == Brightness.dark
                                    ? Colors.grey.shade900
                                    : Colors.grey.shade200,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12.0),
                                ),
                                highlightElevation: 0,
                                child: Text(
                                  'Close',
                                  style: TextStyle(
                                    color: Theme.of(context).brightness == Brightness.dark
                                        ? Colors.white
                                        : Colors.black,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                      child: Align(
                          alignment: Alignment.centerLeft,
                          child: Row(
                            children: [
                              Icon(Icons.display_settings),
                              SizedBox(
                                width: 10,
                              ),
                              Text("Display mode"),
                            ],
                          )),
                    ),
                    SizedBox(
                      height: 10,
                    ),
                    MaterialButton(
                      minWidth: double.infinity,
                      height: 80,
                      elevation: 0,
                      color: Theme.of(context).brightness == Brightness.dark
                          ? Colors.grey.shade900
                          : Colors.grey.shade200,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12.0),
                      ),
                      onPressed: () {
                        Get.to(() => About());
                      },
                      child: Align(
                          alignment: Alignment.centerLeft,
                          child: Row(
                            children: [
                              Icon(Icons.contact_support_sharp),
                              SizedBox(
                                width: 10,
                              ),
                              Text("About Us"),
                            ],
                          )),
                    ),
                    SizedBox(
                      height: 10,
                    ),
                    Obx(
                      () => loggedout.isLoading.value
                          ? Center(child: CircularProgressIndicator(color: Colors.white))
                          : MaterialButton(
                              minWidth: double.infinity,
                              height: 80,
                              elevation: 0,
                              color: Theme.of(context).brightness == Brightness.dark
                                  ? Colors.grey.shade900
                                  : Colors.grey.shade200,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12.0),
                              ),
                              onPressed: () async {
                                String? token = await getToken();
                                print(token);
                                loggedout.logout(token!);
                              },
                              child: Align(
                                  alignment: Alignment.centerLeft,
                                  child: Row(
                                    children: [
                                      Icon(Icons.logout),
                                      SizedBox(
                                        width: 10,
                                      ),
                                      Text("Logout"),
                                    ],
                                  )),
                            ),
                    ),
                  ],
                )),
          ],
        ),
      ),
    );
  }
}
