import 'dart:convert';
import 'package:http/http.dart' as http;

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pharmacy/Suppliers/suppliersClass.dart';
import 'package:pharmacy/extras/link.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Searchcontroller extends GetxController {
  var suppliers = <Suppliers>[].obs;
  var isLoading = false.obs;

  Future<void> searchSuppliers(String query) async {
    if (query.isEmpty) {
      suppliers.clear();
      return;
    }
    isLoading.value = true;
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('login_token');
    try {
      final response = await http.get(
        Uri.parse('$link/api/searchForSuppliers?search=$query'),
        headers: {
          'authorization': 'Bearer $token',
          'Accept': 'application/json',
        },
      );
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        suppliers.value = List<Suppliers>.from(data['data'].map(
          (s) => Suppliers.fromJson(s),
        ));
      } else {
        print(response.body);
      }
    } catch (e) {
      print(e);
    } finally {
      isLoading.value = false;
    }
  }
}
