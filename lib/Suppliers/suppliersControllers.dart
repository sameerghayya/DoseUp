import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pharmacy/Suppliers/showSuppliersScreen.dart';
import 'package:pharmacy/Suppliers/suppliersClass.dart';
import 'package:pharmacy/extras/link.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;

class Suppliersfetchcontroller extends GetxController {
  var suppliers = <Suppliers>[].obs;
  var isLoading = false.obs;
  var message = ''.obs;

  @override
  void onInit() async {
    fetchSuppliers();
    super.onInit();
  }

  Future<void> addSupplier(String name, String phone, String address) async {
    isLoading.value = true;
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('login_token');
    try {
      final response = await http.post(Uri.parse('$link/api/createSupplier'), headers: {
        'authorization': 'Bearer $token',
        'Accept': 'application/json',
      }, body: {
        'name': name,
        'phone': phone,
        'address': address,
      });
      if (response.statusCode == 201) {
        final data = jsonDecode(response.body);
        print(data);
        Get.back();
        Get.snackbar(
          'Added',
          'Supplier added successfully',
          backgroundColor: Colors.greenAccent,
          colorText: Colors.white,
          snackPosition: SnackPosition.BOTTOM,
          margin: EdgeInsets.all(16),
        );
      } else if (response.statusCode == 422) {
        Get.snackbar(
          'Error',
          'Either Supplier name or phone number already exist',
        );
      } else {
        message.value = 'Failed to create supplier';
      }
    } catch (e) {
      message.value = 'Error: $e';
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> editSupplier(int id, String newName, String newPhone, String newAddress) async {
    isLoading.value = true;
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('login_token');
    try {
      final response = await http.post(
        Uri.parse('$link/api/updateSupplier/$id'),
        headers: {
          'Authorization': 'Bearer $token',
          'Accept': 'application/json',
          'Content-Type': 'application/json',
        },
        body: jsonEncode({
          'name': newName,
          'phone': newPhone,
          'address': newAddress,
        }),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        print(data);
        Get.back();
        Get.snackbar(
          'Updated',
          'Supplier updated successfully',
          backgroundColor: Colors.green,
          colorText: Colors.white,
          snackPosition: SnackPosition.BOTTOM,
          margin: EdgeInsets.all(16),
        );
        await fetchSuppliers();
      } else {
        final data = jsonDecode(response.body);
        Get.snackbar(
          'Error',
          data['message'] ?? 'Failed to update supplier',
          backgroundColor: Colors.redAccent,
          colorText: Colors.white,
          snackPosition: SnackPosition.BOTTOM,
          margin: EdgeInsets.all(16),
        );
      }
    } catch (e) {
      Get.snackbar(
        'Error',
        'Something went wrong: $e',
        backgroundColor: Colors.redAccent,
        colorText: Colors.white,
        snackPosition: SnackPosition.BOTTOM,
        margin: EdgeInsets.all(16),
      );
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> searchSuppliers(String query) async {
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
        Get.snackbar('Search Failed', 'No results found',
            backgroundColor: Colors.orange,
            colorText: Colors.white,
            margin: EdgeInsets.all(16),
            snackPosition: SnackPosition.BOTTOM);
      }
    } catch (e) {
      Get.snackbar('Error', 'Search failed: $e',
          backgroundColor: Colors.red,
          colorText: Colors.white,
          margin: EdgeInsets.all(16),
          snackPosition: SnackPosition.BOTTOM);
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> fetchSuppliers() async {
    isLoading.value = true;
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('login_token');
    try {
      final response = await http.get(
        Uri.parse('$link/api/getAllSuppliers'),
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
      } else if (response.statusCode == 404) {
        Get.snackbar('No Supliers Found', 'Try to add a supplier and it will appear here',
            backgroundColor: Colors.greenAccent,
            colorText: Colors.black,
            margin: EdgeInsets.all(16),
            snackPosition: SnackPosition.BOTTOM);
      } else {
        Get.snackbar('Error', 'Failed to load suppliers',
            backgroundColor: Colors.redAccent,
            colorText: Colors.white,
            margin: EdgeInsets.all(16),
            snackPosition: SnackPosition.BOTTOM);
      }
    } catch (e) {
      Get.snackbar('Error', 'Something went wrong: $e');
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> deleteSupplier(int id) async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('login_token');
    try {
      final response = await http.post(
        Uri.parse('$link/api/deleteSupplier/$id'),
        headers: {
          'authorization': 'Bearer $token',
          'Accept': 'application/json',
        },
      );
      if (response.statusCode == 200) {
        suppliers.removeWhere((s) => s.id == id);
        Get.snackbar('Deleted', 'Supplier removed successfully',
            backgroundColor: Colors.green,
            colorText: Colors.white,
            margin: EdgeInsets.all(16),
            snackPosition: SnackPosition.BOTTOM);
      } else {
        Get.snackbar('Error', 'Failed to delete supplier',
            backgroundColor: Colors.redAccent,
            colorText: Colors.white,
            margin: EdgeInsets.all(16),
            snackPosition: SnackPosition.BOTTOM);
      }
    } catch (e) {
      Get.snackbar('Error', 'Delete failed: $e',
          backgroundColor: Colors.green,
          colorText: Colors.white,
          margin: EdgeInsets.all(16),
          snackPosition: SnackPosition.BOTTOM);
    }
  }
}
