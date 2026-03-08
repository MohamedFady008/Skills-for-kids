import 'package:client_app/swipe_card/child_evaluation.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../componants/evaluationcard.dart';
import 'evaluation_info_controller.dart';

class EvaluationInfo extends StatelessWidget {
  final String childId;
  final String childName;

  const EvaluationInfo(
      {super.key, required this.childId, required this.childName});

  @override
  Widget build(BuildContext context) {
    final EvaluationInfoController controller =
        Get.put(EvaluationInfoController(childId));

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
      body: StreamBuilder<QuerySnapshot>(
        stream: controller.examsStream,
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return const Center(child: Text('Something went wrong'));
          }
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(color: Color(0xff2c799e)),
            );
          }
          final documents = snapshot.data?.docs ?? [];
          return ListView.builder(
            padding: const EdgeInsets.all(10.0),
            itemCount: documents.length,
            itemBuilder: (context, index) {
              final data = documents[index].data() as Map<String, dynamic>;
              final docID = documents[index].id;
              final evaluation = data['Evaluation'];
              return Padding(
                padding: const EdgeInsets.only(bottom: 12.0),
                child: GestureDetector(
                  onTap: () {
                    Get.to(() =>
                        ChildEvaluation(examId: docID, evaluation: evaluation));
                  },
                  child: EvaluationCard(
                    examName: data['Exam Name'],
                    score: data['Score'],
                    evaluation: evaluation,
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
