import 'package:get/get.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'model.dart';

class ChildEvaluationController extends GetxController {
  final String examId;
  final String evaluation;

  ChildEvaluationController(this.examId, this.evaluation);

  var currentPage = 0.obs;
  var dataList = <DataModel>[].obs;
  late PageController pageController;

  @override
  void onInit() {
    super.onInit();
    pageController =
        PageController(initialPage: currentPage.value, viewportFraction: 0.8);
    fetchData();
  }

  @override
  void onClose() {
    pageController.dispose();
    super.onClose();
  }

  String examNameFun(int id) {
    if (id == 101 || id == 201 || id == 301 || id == 401 || id == 501) {
      return 'الاداء الاستقلالي';
    } else if (id == 102 || id == 202 || id == 302 || id == 402 || id == 502) {
      return 'النمو الجسمي';
    } else if (id == 103 || id == 203 || id == 303 || id == 403 || id == 503) {
      return 'ارتقاء اللغة';
    } else if (id == 104 || id == 204 || id == 304 || id == 404 || id == 504) {
      return 'الإعداد والوقـت';
    } else if (id == 105 || id == 205 || id == 305 || id == 405 || id == 505) {
      return 'التوجـه الذاتي';
    } else if (id == 106 || id == 206 || id == 306 || id == 406 || id == 506) {
      return 'التنشئة الاجتماعية';
    } else if (id == 107 || id == 207 || id == 307 || id == 407 || id == 507) {
      return 'النشاط الاقتصادي';
    } else if (id == 108 || id == 208 || id == 308 || id == 408 || id == 508) {
      return 'الانشطة المنزلية';
    } else if (id == 109 || id == 209 || id == 309 || id == 409 || id == 509) {
      return 'تحمل المسئولية';
    } else {
      return 'النشاط المهني';
    }
  }

  Future<void> fetchData() async {
    try {
      final docRef = FirebaseFirestore.instance
          .collection('images')
          .doc(examNameFun(int.parse(examId)));
      final docSnapshot = await docRef.get();
      if (docSnapshot.exists) {
        final data = docSnapshot.data() as Map<String, dynamic>;
        final imageList = data.entries.map((entry) {
          return DataModel(
              entry.value['title'], entry.key, entry.value['text']);
        }).toList();
        dataList.value = imageList;
      }
    } catch (e) {
      // Handle errors gracefully
    }
  }
}
