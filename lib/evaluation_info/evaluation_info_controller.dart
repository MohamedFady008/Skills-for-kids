import 'package:get/get.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class EvaluationInfoController extends GetxController {
  final String childId;
  late final Stream<QuerySnapshot> examsStream;

  EvaluationInfoController(this.childId) {
    examsStream = FirebaseFirestore.instance
        .collection(
            'users/${FirebaseAuth.instance.currentUser!.uid}/child/$childId/exams')
        .snapshots();
  }
}
