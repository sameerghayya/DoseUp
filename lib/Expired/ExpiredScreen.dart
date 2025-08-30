import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:pharmacy/Expired/expiredController.dart';
import 'package:pharmacy/extras/themeData.dart';

class Expiredscreen extends StatelessWidget {
  Expiredscreen({super.key});
  final ExpiredMedicineController controller = Get.put(ExpiredMedicineController());
  @override
  Widget build(BuildContext context) {
    controller.fetchExpiredMedicines();
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Expired Medicine',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 24,
                ),
              ),
              Divider(
                height: 15,
                color: mySeedColor1,
                thickness: 4,
              ),
              SizedBox(
                height: 30,
              ),
              Obx(() {
                if (controller.isLoading.value) {
                  return Center(child: CircularProgressIndicator());
                }

                if (controller.expiredMedicines.isEmpty) {
                  return Center(child: Text("No expired medicines found"));
                }

                return ListView.builder(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  itemCount: controller.expiredMedicines.length,
                  itemBuilder: (context, index) {
                    final med = controller.expiredMedicines[index];
                    return Card(
                      color: Theme.of(context).brightness == Brightness.dark
                          ? Colors.grey.shade900
                          : Colors.grey.shade200,
                      elevation: 0,
                      clipBehavior: Clip.antiAlias,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                      margin: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      child: ListTile(
                        subtitle: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(med.tradeName,
                                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                            Text(
                              "Scientific Name: ${med.scientificName}",
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Colors.grey.shade600,
                              ),
                            ),
                            Text("Type: ${med.type} - Dose: ${med.dose}",
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: Colors.grey.shade600,
                                )),
                            Text("Available: ${med.availableQuantity} units",
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: Colors.grey.shade600,
                                )),
                            Text('Price: ${med.sellingPrice}',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: Colors.grey.shade600,
                                )),
                          ],
                        ),
                      ),
                    );
                  },
                );
              }),
            ],
          ),
        ),
      ),
    );
  }
}
