import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';

class ExamsController extends GetxController {
  final int age;
  final String childId;
  var examNames = <String>[].obs;
  var isLoading = true.obs;
  var errorMessage = ''.obs;

  final FirebaseAuth _auth;
  final FirebaseFirestore _firestore;

  ExamsController({
    required this.age,
    required this.childId,
    required FirebaseAuth auth,
    required FirebaseFirestore firestore,
  })  : _auth = auth,
        _firestore = firestore;

  @override
  void onInit() {
    super.onInit();
    _getExamNames();
  }

  String get ageCollection => _getAgeCollection(age);

  String _getAgeCollection(int age) {
    if (age >= 6 && age <= 7) {
      return '6-7';
    } else if (age >= 8 && age <= 9) {
      return '8-9';
    } else if (age >= 10 && age <= 12) {
      return '10-12';
    } else if (age >= 13 && age <= 15) {
      return '13-15';
    } else if (age >= 16 && age <= 18) {
      return '16-18';
    } else {
      return 'ageTests';
    }
  }

  Future<void> _getExamNames() async {
    try {
      isLoading(true);
      final List<String> examNamesFromFirestore =
          await _getExamNamesFromFirestore();
      final QuerySnapshot exams = await _firestore
          .collection('tests/$ageCollection/ageTests')
          .orderBy("testID", descending: false)
          .get();
      final List<String> allExamNames =
          exams.docs.map((doc) => doc.id).toList();
      examNames.value = allExamNames
          .where((examName) => !examNamesFromFirestore.contains(examName))
          .toList();
    } catch (e) {
      errorMessage(e.toString());
    } finally {
      isLoading(false);
    }
  }

  Future<List<String>> _getExamNamesFromFirestore() async {
    final QuerySnapshot exams = await FirebaseFirestore.instance
        .collection('users/${_auth.currentUser!.uid}/child/$childId/exams')
        .get();
    return exams.docs
        .map((doc) => doc.get('Exam Name'))
        .toList()
        .cast<String>();
  }
}
