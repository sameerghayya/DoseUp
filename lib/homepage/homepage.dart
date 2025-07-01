import 'package:flutter/material.dart';
import 'package:pharmacy/homepage/items.dart';

class Homepage extends StatelessWidget {
  Homepage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Padding(padding: EdgeInsets.only(top: 10, left: 130)),
          Padding(
            padding: EdgeInsets.all(6),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Homepage',
                style: TextStyle(
                    fontSize: 18, fontWeight: FontWeight.bold, color: Colors.grey.shade700),
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.all(6),
            child: Container(
              height: 400,
              width: 400,
              child: GridView.builder(
                  itemCount: buttonlabels.length,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                  ),
                  itemBuilder: (context, index) {
                    return InkWell(
                      onTap: () {
                        print('Tapped ${buttonlabels[index]}');
                      },
                      child: Ink(
                          decoration: BoxDecoration(
                            color: buttoncolors[index],
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(buttonicons[index]),
                              Text(
                                buttonlabels[index],
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                ),
                              ),
                            ],
                          )),
                    );
                  }),
            ),
          ),
        ],
      ),
    );
  }
}
