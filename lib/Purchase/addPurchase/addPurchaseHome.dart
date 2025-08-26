import 'package:flutter/material.dart';
import 'package:pharmacy/Purchase/addPurchase/addPurchaseBarcode/addHomePurchaseBarcodeScreen.dart';
import 'package:pharmacy/Purchase/addPurchase/addPurchaseNoBarcode/addPurchaseScreen.dart';
import 'package:pharmacy/extras/themeData.dart';

class Addpurchasehome extends StatelessWidget {
  const Addpurchasehome({super.key, this.initialIndex = 0});
  final int initialIndex;
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      initialIndex: initialIndex,
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            'Purchase',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          bottom: TabBar(
            indicator: UnderlineTabIndicator(
              borderSide: BorderSide(
                width: 3,
                color: mySeedColor1,
              ),
            ),
            tabs: [
              Tab(icon: Icon(Icons.barcode_reader), text: 'Existing product'),
              Tab(icon: Icon(Icons.new_label), text: 'New product'),
            ],
          ),
        ),
        body: TabBarView(children: [
          AddHomepurchasebarcodescreen(),
          AddPurchaseScreen(),
        ]),
      ),
    );
  }
}
