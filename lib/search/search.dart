import 'package:flutter/material.dart';
import 'package:pharmacy/extras/themeData.dart';
import 'package:pharmacy/search/medicinesSearch/searchMedicinesScreen.dart';
import 'package:pharmacy/search/supplierSearch/searchSuppliersScreen.dart';

class Search extends StatelessWidget {
  const Search({super.key});
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
        length: 2,
        child: Scaffold(
          appBar: AppBar(
            title: Text(
              'Search',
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
                Tab(
                  icon: Icon(Icons.person),
                  text: 'Suppliers',
                ),
                Tab(
                  icon: Icon(Icons.medication_outlined),
                  text: 'Medicines',
                )
              ],
            ),
          ),
          body: TabBarView(children: [Searchsuppliersscreen(), Searchmedicinesscreen()]),
        ));
  }
}
