import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../componants/cardchiled.dart';
import '../evaluation_info/evaluation_info.dart';
import 'evaluation_controller.dart';

class Evaluation extends StatelessWidget {
  const Evaluation({super.key});

  @override
  Widget build(BuildContext context) {
    final EvaluationController controller = Get.put(EvaluationController());

    return Scaffold(
      backgroundColor: const Color(0xff0a1d26),
      appBar: AppBar(
        backgroundColor: const Color(0xff2c799e),
        title: const Text(
          'التقييم',
          style: TextStyle(color: Color(0xffffffff)),
        ),
        centerTitle: true,
        leading: const BackButton(color: Color(0xffffffff)),
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(
            child: CircularProgressIndicator(color: Color(0xff2c799e)),
          );
        }

        if (controller.errorMessage.isNotEmpty) {
          return Center(child: Text(controller.errorMessage.value));
        }

        if (controller.kids.isEmpty) {
          return const Center(child: Text('No children found'));
        }

        return GridView.builder(
          itemCount: controller.kids.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2, // Adjust grid column count as needed
          ),
          itemBuilder: (BuildContext context, int index) {
            final document = controller.kids[index];
            return ChildCard(
              onPressed: () {
                Get.to(() => EvaluationInfo(
                    childId: document.id, childName: document['name']));
              },
              text1: document['name'],
              text2: document['age'].toString(),
            );
          },
        );
      }),
    );
  }
}
