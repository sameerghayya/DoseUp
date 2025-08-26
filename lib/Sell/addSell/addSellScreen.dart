import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pharmacy/Sell/addSell/addSellClass.dart';
import 'package:pharmacy/Sell/addSell/addSellController.dart';
import 'package:pharmacy/extras/themeData.dart';

class Addsellscreen extends StatelessWidget {
  Addsellscreen({super.key, this.barcode});
  final formKey = GlobalKey<FormState>();
  final Addsellcontroller sellcontroller = Get.put(Addsellcontroller());
  final String? barcode;
  final quantitycontroller = TextEditingController();
  @override
  Widget build(BuildContext context) {
    final barcodecontroller = TextEditingController(text: barcode);
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Add new Sell',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.all(30),
        child: Form(
          key: formKey,
          child: Column(
            children: [
              SizedBox(
                height: 20,
              ),
              TextFormField(
                enabled: false,
                controller: barcodecontroller,
                decoration: InputDecoration(
                  fillColor: Theme.of(context).brightness == Brightness.dark
                      ? Colors.grey.shade900
                      : Colors.grey.shade200,
                  filled: true,
                  labelText: "Barcode",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
              SizedBox(
                height: 30,
              ),
              TextFormField(
                controller: quantitycontroller,
                decoration: InputDecoration(
                  labelText: "Quantity",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
              SizedBox(
                height: 24,
              ),
              Obx(() => MaterialButton(
                    minWidth: double.infinity,
                    height: 50,
                    color: mySeedColor1,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12.0),
                    ),
                    onPressed: sellcontroller.isLoading.value
                        ? null
                        : () {
                            sellcontroller.addSells(barcode!, int.parse(quantitycontroller.text));
                          },
                    child: sellcontroller.isLoading.value
                        ? CircularProgressIndicator(color: Colors.white)
                        : Text('Submit Sell'),
                  ))
            ],
          ),
        ),
      ),
    );
  }
}
