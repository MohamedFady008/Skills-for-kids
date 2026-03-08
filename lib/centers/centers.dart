import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../componants/cardcenters.dart';
import 'centers_controller.dart';

class Centers extends StatelessWidget {
  const Centers({super.key});

  @override
  Widget build(BuildContext context) {
    final CentersController controller = Get.put(CentersController());
    return Scaffold(
      backgroundColor: const Color(0xff0a1d26),
      appBar: AppBar(
        title: const Text(
          'Centers',
          style: TextStyle(
            color: Color(0xffffffff),
          ),
        ),
        centerTitle: true,
        backgroundColor: const Color(0xff2c799e),
        leading: const BackButton(
          color: Color(0xffffffff),
        ),
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(
            child: CircularProgressIndicator(color: Color(0xff2c799e)),
          );
        }

        if (controller.centersList.isEmpty) {
          return const Center(
            child: Text('Something went wrong'),
          );
        }

        return ListView.builder(
          itemCount: controller.centersList.length,
          itemBuilder: (BuildContext context, int index) {
            final center = controller.centersList[index];
            return CardCenters(
              name: center['name'] ?? '',
              address: center['place'] ?? '',
              phone: center['phone']?.toString() ?? '',
            );
          },
        );
      }),
    );
  }
}
