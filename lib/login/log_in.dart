import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pharmacy/home/home.dart';
import 'package:pharmacy/login/auth_middleware.dart';
import 'package:pharmacy/login/login_func.dart';
import 'package:pharmacy/login/shared_preferences.dart';
import 'package:pharmacy/login/validation.dart';

class LoginScreen extends StatelessWidget {
  final Validation valid = Get.put(Validation());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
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
                        labelText: 'Enter username',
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
                        labelText: 'Enter password',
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
            MaterialButton(
              minWidth: double.infinity,
              color: Theme.of(context).brightness == Brightness.dark
                  ? Colors.blue.shade500
                  : Colors.blue.shade100,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12.0),
              ),
              height: 50,
              child: const Text('Log In'),
              onPressed: () {
                valid.validPassword();
                valid.validUsername();
                login(valid.usernamecontroller.text, valid.passwordcontroller.text);
              },
            ),
          ],
        ),
      ),
    );
  }
}
