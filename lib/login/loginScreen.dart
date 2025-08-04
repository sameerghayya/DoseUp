import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pharmacy/extras/themeData.dart';
import 'package:pharmacy/home/home.dart';
import 'package:pharmacy/login/shared_preferences.dart';
import 'package:pharmacy/login/validationController.dart';

class LoginScreen extends StatelessWidget {
  final ValidationController valid = Get.put(ValidationController());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        height: 1000,
        decoration: BoxDecoration(
            gradient: LinearGradient(
          colors: Theme.of(context).brightness == Brightness.dark
              ? [mySeedColor1, Colors.black]
              : [mySeedColor2, Colors.black],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        )),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              SizedBox(
                height: 80,
              ),
              Image.asset(
                  height: 300,
                  width: 300,
                  color:
                      Theme.of(context).brightness == Brightness.dark ? Colors.white : Colors.black,
                  "Images/667591a1-2d55-48cf-bbc0-6f7a53893d19.png"),
              SizedBox(
                height: 10,
              ),
              Form(
                child: Column(
                  children: [
                    Obx(
                      () => TextFormField(
                        controller: valid.usernamecontroller,
                        decoration: InputDecoration(
                          errorText: valid.usernameerror.value,
                          hintText: 'Enter username',
                          labelStyle: TextStyle(color: Colors.black),
                          floatingLabelBehavior: FloatingLabelBehavior.auto,
                          filled: true,
                          fillColor: Theme.of(context).brightness == Brightness.dark
                              ? Colors.grey.shade800
                              : Colors.grey.shade100,
                          border: const OutlineInputBorder(
                            borderRadius: BorderRadius.all(Radius.circular(12)),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Obx(
                      () => TextFormField(
                        controller: valid.passwordcontroller,
                        decoration: InputDecoration(
                          errorText: valid.passworderror.value,
                          floatingLabelBehavior: FloatingLabelBehavior.auto,
                          hintText: 'Enter password',
                          filled: true,
                          fillColor: Theme.of(context).brightness == Brightness.dark
                              ? Colors.grey.shade800
                              : Colors.grey.shade100,
                          border: const OutlineInputBorder(
                            borderRadius: BorderRadius.all(Radius.circular(12)),
                          ),
                        ),
                        obscureText: true,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              Obx(
                () => valid.isLoading.value
                    ? CircularProgressIndicator(color: Colors.white)
                    : MaterialButton(
                        minWidth: double.infinity,
                        color: Theme.of(context).brightness == Brightness.dark
                            ? mySeedColor1
                            : mySeedColor2,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12.0),
                        ),
                        height: 50,
                        onPressed: () async {
                          valid.validPassword();
                          valid.validUsername();
                          FocusScope.of(context).unfocus();
                          await valid.login(
                              valid.usernamecontroller.text, valid.passwordcontroller.text);
                        },
                        child: Text('Login'),
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
