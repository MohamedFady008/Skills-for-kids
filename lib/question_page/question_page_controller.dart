import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'function.dart';

class QuestionController extends GetxController {
  final String examName;
  final String age;
  final String childId;

  final pageController = PageController();
  final List<int> selectedChoices = [];
  late final String ageCollection;
  List<QueryDocumentSnapshot<Map<String, dynamic>>> questions = [];
  bool isLoading = true;

  QuestionController({
    required this.examName,
    required this.age,
    required this.childId,
  });

  @override
  void onInit() {
    super.onInit();
    ageCollection = age;
    _fetchQuestions();
  }

  Future<void> _fetchQuestions() async {
    try {
      final futures = [
        FirebaseFirestore.instance
            .collection('tests/$ageCollection/ageTests/$examName/multi')
            .get(),
        FirebaseFirestore.instance
            .collection('tests/$ageCollection/ageTests/$examName/multi_if')
            .get(),
        FirebaseFirestore.instance
            .collection('tests/$ageCollection/ageTests/$examName/only')
            .get(),
      ];

      final results = await Future.wait(futures);

      questions = [
        ...results[0].docs,
        ...results[1].docs,
        ...results[2].docs,
      ];
    } catch (e) {
      Get.snackbar('Error', e.toString());
    } finally {
      isLoading = false;
      update();
    }
  }

  void finish(List<int> tempSelectedChoices, bool isMultiWithFunction,
      int choicesLength) async {
    if (tempSelectedChoices.isEmpty) {
      Get.dialog(
        AlertDialog(
          title: const Text(
            'Error!',
            style: TextStyle(color: Colors.redAccent),
          ),
          content: const Text(
              'Please select at least one choice before finishing the quiz.'),
          actions: [
            TextButton(
              onPressed: () => Get.back(),
              child: const Text('OK'),
            ),
          ],
        ),
      );
      return;
    }

    if (isMultiWithFunction) {
      selectedChoices
          .add(calculateFinalValue(choicesLength, tempSelectedChoices.length));
    } else {
      selectedChoices.addAll(tempSelectedChoices);
    }
    await _onFinishPressed();
  }

  void next(List<int> tempSelectedChoices, bool isMultiWithFunction,
      int choicesLength) {
    if (tempSelectedChoices.isEmpty) {
      Get.dialog(
        AlertDialog(
          title: const Text(
            'Error!',
            style: TextStyle(color: Colors.redAccent),
          ),
          content: const Text(
              'Please select at least one choice before proceeding to the next question.'),
          actions: [
            TextButton(
              onPressed: () => Get.back(),
              child: const Text('OK'),
            ),
          ],
        ),
      );
      return;
    }

    if (isMultiWithFunction) {
      selectedChoices
          .add(calculateFinalValue(choicesLength, tempSelectedChoices.length));
    } else {
      selectedChoices.addAll(tempSelectedChoices);
    }
    if (pageController.page!.toInt() < questions.length - 1) {
      pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeIn,
      );
    }
  }

  Future<void> _onFinishPressed() async {
    int sum = selectedChoices.fold(0, (prev, element) => prev + element);
    int? testID;

    if (questions.isNotEmpty) {
      DocumentSnapshot testDoc = await FirebaseFirestore.instance
          .collection('tests')
          .doc(ageCollection)
          .collection('ageTests')
          .doc(examName)
          .get();

      if (testDoc.exists) {
        var testIDValue = testDoc.get('testID');
        if (testIDValue != null && testIDValue is String) {
          testID = int.tryParse(testIDValue);
        } else if (testIDValue is int) {
          testID = testIDValue;
        }
      }
    }

    if (testID != null) {
      evaluateResult(testID, sum, examName, childId);
    }
  }

  int calculateFinalValue(int choices, int selectedChoice) {
    return (choices - 1) - selectedChoice;
  }

  @override
  void onClose() {
    pageController.dispose();
    super.onClose();
  }
}
