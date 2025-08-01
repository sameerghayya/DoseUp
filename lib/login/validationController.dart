import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pharmacy/extras/link.dart';
import 'package:pharmacy/home/home.dart';
import 'package:pharmacy/login/shared_preferences.dart';

class ValidationController extends GetxController {
  final passwordcontroller = TextEditingController();
  final usernamecontroller = TextEditingController();
  final passworderror = RxnString();
  final usernameerror = RxnString();
  var isLoading = false.obs;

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

  Future<void> login(String username, String password) async {
    isLoading.value = true;
    final url = Uri.parse('$link/api/pharmacist/login');
    try {
      final response = await http.post(url, headers: {
        'Accept': 'application/json',
      }, body: <String, String>{
        'username': username,
        'password': password,
      });
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final mytoken = data['token'];
        saveToken(mytoken);

        print(data);
        Get.off(() => Home());
      } else {
        isLoading.value = false;
        print('Login failed:  ${response.body}, ${response.statusCode}');
        Get.snackbar(
          'Error',
          'Wrong username or password',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.red,
          colorText: Colors.white,
          margin: EdgeInsets.all(16),
        );
      }
    } catch (e) {
      print('Error: $e');
    }
  }
}
