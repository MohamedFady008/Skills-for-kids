import 'package:client_app/question_page/question_page_controller.dart';
import 'package:flutter/material.dart';
import '../componants/answers.dart';
import '../componants/question.dart';
import 'package:get/get.dart';

class QuestionPage extends StatelessWidget {
  final String examName;
  final String age;
  final String childId;

  const QuestionPage({
    super.key,
    required this.examName,
    required this.age,
    required this.childId,
  });

  @override
  Widget build(BuildContext context) {
    RadioGroupController radioGroupController = RadioGroupController();
    return GetBuilder<QuestionController>(
      init: QuestionController(examName: examName, age: age, childId: childId),
      builder: (controller) {
        if (controller.isLoading) {
          return const Scaffold(
            body: Center(
              child: Text(
                'Questions Loading...',
                style: TextStyle(
                  color: Color(0xff1b4b62),
                  fontSize: 30,
                ),
              ),
            ),
          );
        }

        return Scaffold(
          body: Stack(
            children: [
              Container(
                height: 250,
                decoration: const BoxDecoration(
                  color: Color(0xff1b4b62),
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(50),
                    bottomRight: Radius.circular(50),
                  ),
                ),
              ),
              Center(
                child: Padding(
                  padding: const EdgeInsets.only(top: 125),
                  child: PageView.builder(
                    controller: controller.pageController,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: controller.questions.length,
                    itemBuilder: (context, index) {
                      final questionData = controller.questions[index].data();
                      final questionName = controller.questions[index].id;
                      final choices = questionData.keys.toList();
                      final isOnlyChoose = controller
                          .questions[index].reference.path
                          .contains('only');
                      final isMultiWithFunction = controller
                          .questions[index].reference.path
                          .contains('multi_if');
                      final tempSelectedChoices = <int>[];

                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisSize: MainAxisSize.max,
                        children: [
                          Question(
                            text: questionName,
                          ),
                          const SizedBox(
                            height: 100,
                          ),
                          Expanded(
                            child: ListView.builder(
                              itemCount: choices.length,
                              itemBuilder: (context, choiceIndex) {
                                final choice = choices[choiceIndex];
                                final choiceValue = questionData[choice];
                                return Answer2(
                                  text: choice,
                                  choiceValue: choiceValue,
                                  isOnlyChoose: isOnlyChoose,
                                  controller: radioGroupController,
                                  onSelected: (int? value) {
                                    if (isOnlyChoose) {
                                      tempSelectedChoices.clear();
                                    }
                                    if (value != null) {
                                      tempSelectedChoices.add(value);
                                    }
                                  },
                                );
                              },
                            ),
                          ),
                          if (index == controller.questions.length - 1)
                            ElevatedButton(
                              onPressed: () {
                                controller.finish(tempSelectedChoices,
                                    isMultiWithFunction, choices.length);
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xff1b4b62),
                                fixedSize: const Size(150, 50),
                              ),
                              child: const Text(
                                'Finish',
                                style: TextStyle(
                                  fontSize: 20,
                                  color: Colors.white,
                                ),
                              ),
                            )
                          else
                            ElevatedButton(
                              onPressed: () {
                                controller.next(tempSelectedChoices,
                                    isMultiWithFunction, choices.length);
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xff1b4b62),
                                fixedSize: const Size(150, 50),
                              ),
                              child: const Text(
                                'Next',
                                style: TextStyle(
                                  fontSize: 20,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          const SizedBox(height: 30),
                        ],
                      );
                    },
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
