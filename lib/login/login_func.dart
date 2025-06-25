import 'dart:convert';
import 'package:get/get.dart';
import 'package:pharmacy/extras/link.dart';
import 'package:http/http.dart' as http;

Future<void> login(String username, String password) async {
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
      print('Login successful: $data');
    } else {
      print('Login failed:  ${response.body}, ${response.statusCode}');
    }
  } catch (e) {
    print('Error: $e');
  }
}
