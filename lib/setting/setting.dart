import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pharmacy/login/validation.dart';
import 'package:pharmacy/main.dart';
import 'package:pharmacy/extras/theme.dart';
import 'package:pharmacy/login/log_in.dart';
import 'package:pharmacy/login/login_func.dart';
import 'package:pharmacy/login/shared_preferences.dart';
import 'package:pharmacy/setting/logout.dart';

class Setting extends StatelessWidget {
  final ThemeController themeController = Get.find();
  final Validation valid = Get.find<Validation>();
  Setting({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
        children: [
          Container(
            padding: EdgeInsets.only(left: 30),
            child: Text(
              'Setting',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
          ),
          SizedBox(
            height: 10,
          ),
          Align(
            alignment: Alignment.center,
            child: Container(
                padding: EdgeInsets.all(10),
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
                                onPressed: () async {
                                  themeController.setLightMode();
                                  Get.back();
                                },
                                highlightColor: Colors.transparent,
                                splashColor: Colors.grey.shade500,
                                child: Text(
                                  'Light Mode',
                                  style: TextStyle(
                                    color: Theme.of(context).brightness == Brightness.dark
                                        ? Colors.white
                                        : Colors.black,
                                  ),
                                ),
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
                              ),
                              SizedBox(height: 20),
                              MaterialButton(
                                onPressed: () async {
                                  themeController.setDarkMode();
                                  Get.back();
                                },
                                highlightColor: Colors.transparent,
                                splashColor: Colors.grey.shade500,
                                child: Text(
                                  'Dark Mode',
                                  style: TextStyle(
                                    color: Theme.of(context).brightness == Brightness.dark
                                        ? Colors.white
                                        : Colors.black,
                                  ),
                                ),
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
                      child: Align(alignment: Alignment.centerLeft, child: Text("Display mode")),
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
                      onPressed: () {},
                      child: Align(alignment: Alignment.centerLeft, child: Text("Another setting")),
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
                      onPressed: () async {
                        String? token = await getToken();
                        print(token);
                        logout(token!);
                      },
                      child: Align(alignment: Alignment.centerLeft, child: Text("Logout")),
                    ),
                  ],
                )),
          ),
        ],
      ),
    );
  }
}
