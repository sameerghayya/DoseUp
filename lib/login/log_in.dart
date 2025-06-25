import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pharmacy/home/home.dart';
import 'package:pharmacy/login/login_func.dart';

class LoginScreen extends StatelessWidget {
  @override
  final TextEditingController username = TextEditingController();
  final TextEditingController password = TextEditingController();

  static final GlobalKey<FormState> _formStateKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          title: const Center(
              child: Text(
        'Sign In',
        style: TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: 30,
        ),
      ))),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Image.asset(
                height: 200,
                width: 250,
                "Images/WhatsApp Image 2025-06-20 at 22.47.24_247765a0.jpg"),
            Text(
              'Enter your username',
              textAlign: TextAlign.left,
            ),
            Form(
              key: _formStateKey,
              child: Column(
                children: [
                  TextFormField(
                      controller: username,
                      decoration: InputDecoration(
                        filled: true,
                        fillColor: Colors.grey[50],
                        border: const OutlineInputBorder(
                          borderRadius: BorderRadius.all(Radius.circular(12)),
                        ),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Enter your username';
                        }
                        return null;
                      }),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: password,
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: Colors.grey[50],
                      border: const OutlineInputBorder(
                        borderRadius: BorderRadius.all(Radius.circular(12)),
                      ),
                    ),
                    obscureText: true,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Enter your password';
                      } else if (value.length < 8) {
                        return 'Password must be at least 8 characters';
                      }
                    },
                  ),
                  const SizedBox(height: 24),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.deepPurple,
                      foregroundColor: Colors.white,
                    ),
                    child: const Text('Sign In'),
                    onPressed: () {
                      login(username.text, password.text);
                      Get.to(() => Home());
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
