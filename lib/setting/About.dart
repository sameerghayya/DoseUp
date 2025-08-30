import 'package:flutter/material.dart';

class About extends StatelessWidget {
  About({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('About'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(
          30,
        ),
        child: Center(
          child: Align(
            alignment: Alignment.center,
            child: Text(
              'DoseUp is an application which helps paharmacisits to manage their Purchasing and Selling their mediicnes effieciently.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
          ),
        ),
      ),
    );
  }
}
