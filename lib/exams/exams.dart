import 'package:auto_size_text/auto_size_text.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';
import '../componants/card.dart';
import '../question_page/question_page.dart';
import 'exams_controller.dart';

class Exams extends StatelessWidget {
  final int age;
  final String childId;
  final String childName;

  const Exams(
      {super.key,
      required this.age,
      required this.childId,
      required this.childName});

  @override
  Widget build(BuildContext context) {
    final ExamsController controller = Get.put(ExamsController(
      age: age,
      childId: childId,
      auth: FirebaseAuth.instance,
      firestore: FirebaseFirestore.instance,
    ));

    return Scaffold(
      backgroundColor: const Color(0xff0a1d26),
      appBar: AppBar(
        backgroundColor: const Color(0xff2c799e),
        title: Text(
          childName,
          style: const TextStyle(color: Color(0xffffffff)),
        ),
        centerTitle: true,
        leading: const BackButton(color: Color(0xffffffff)),
      ),
      body: Obx(() {
        if (controller.isLoading.isTrue) {
          return const Center(
            child: AutoSizeText(
              'Exams Loading...',
              style: TextStyle(
                color: Color(0xff1b4b62),
                fontSize: 30,
              ),
            ),
          );
        }

        if (controller.errorMessage.isNotEmpty) {
          return Center(
            child: AutoSizeText(
              controller.errorMessage.value,
              style: const TextStyle(
                color: Colors.red,
                fontSize: 18,
              ),
            ),
          );
        }

        return ListView.separated(
          itemCount: controller.examNames.length,
          itemBuilder: (context, index) {
            return Padding(
              padding: const EdgeInsets.only(top: 20, left: 20),
              child: AppCard(
                onPressed: () {
                  Get.offAll(() => QuestionPage(
                        examName: controller.examNames[index],
                        age: controller.ageCollection,
                        childId: controller.childId,
                      ));
                },
                text1: controller.examNames[index],
              ),
            );
          },
          separatorBuilder: (context, index) => const SizedBox(height: 10),
        );
      }),
    );
  }
}
