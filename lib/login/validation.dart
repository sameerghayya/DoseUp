import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Validation extends GetxController {
  final passwordcontroller = TextEditingController();
  final usernamecontroller = TextEditingController();
  final passworderror = RxnString();
  final usernameerror = RxnString();

  void validPassword() {
    final password = passwordcontroller.text;
    if (password.isEmpty) {
      passworderror.value = 'Password cannot be empty';
    } else if (password.length < 8) {
      passworderror.value = 'Passwords should be at least 8 characters';
    } else {
      passworderror.value = null;
    }
  }

  void validUsername() {
    final username = usernamecontroller.text;
    if (username.isEmpty) {
      usernameerror.value = 'Username cannot be left empty';
    }
  }

  @override
  void onClose() {
    usernamecontroller.clear();
    passwordcontroller.clear();
    passwordcontroller.dispose();
    usernamecontroller.dispose();
    super.onClose();
  }
}
