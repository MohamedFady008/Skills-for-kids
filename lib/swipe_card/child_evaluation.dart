import 'package:get/get.dart';
import 'child_evaluation_controller.dart';
import 'package:auto_size_text/auto_size_text.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'dart:math';
import 'package:flutter/material.dart';
import 'details_screen.dart';
import 'model.dart';

class ChildEvaluation extends StatelessWidget {
  final String examId;
  final String evaluation;

  const ChildEvaluation(
      {super.key, required this.examId, required this.evaluation});

  @override
  Widget build(BuildContext context) {
    final ChildEvaluationController controller =
        Get.put(ChildEvaluationController(examId, evaluation));

    return Scaffold(
      backgroundColor: const Color(0xff1b4b62),
      body: Obx(() {
        if (controller.evaluation == 'اداء جيد') {
          return const Center(
            child: Text(
              'You are Good',
              style: TextStyle(
                color: Colors.white,
                fontSize: 30,
                fontWeight: FontWeight.bold,
              ),
            ),
          );
        }
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 40),
          child: Column(
            children: <Widget>[
              Padding(
                padding: const EdgeInsets.all(40.0),
                child: Center(
                  child: AutoSizeText(
                    controller.examNameFun(int.parse(controller.examId)),
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      fontSize: 30,
                    ),
                  ),
                ),
              ),
              AspectRatio(
                aspectRatio: 0.85,
                child: PageView.builder(
                  itemCount: controller.dataList.length,
                  physics: const ClampingScrollPhysics(),
                  controller: controller.pageController,
                  itemBuilder: (context, index) {
                    return _carouselView(index, controller);
                  },
                ),
              ),
            ],
          ),
        );
      }),
    );
  }

  Widget _carouselView(int index, ChildEvaluationController controller) {
    return AnimatedBuilder(
      animation: controller.pageController,
      builder: (context, child) {
        double value = 0.0;
        if (controller.pageController.position.haveDimensions) {
          value = index.toDouble() - (controller.pageController.page ?? 0);
          value = (value * 0.038).clamp(-1, 1);
        }
        return Transform.rotate(
          angle: pi * value,
          child: _carouselCard(controller.dataList[index]),
        );
      },
    );
  }

  Widget _carouselCard(DataModel data) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(25),
        color: const Color(0xff2c799e),
      ),
      child: Column(
        children: <Widget>[
          Expanded(
            child: Hero(
              tag: data.imageName,
              child: GestureDetector(
                onTap: () {
                  Get.to(() => DetailsScreen(data: data));
                },
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(30),
                    image: DecorationImage(
                      image: CachedNetworkImageProvider(data.imageName),
                      fit: BoxFit.fill,
                    ),
                  ),
                ),
              ),
            ),
          ),
          Center(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: AutoSizeText(
                textAlign: TextAlign.center,
                data.title ?? '',
                maxLines: 4,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
