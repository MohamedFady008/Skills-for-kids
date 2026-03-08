import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';

class EvaluationController extends GetxController {
  var kids = <QueryDocumentSnapshot>[].obs;
  var isLoading = true.obs;
  var errorMessage = ''.obs;

  @override
  void onInit() {
    super.onInit();
    fetchKids();
  }

  Future<void> fetchKids() async {
    try {
      CollectionReference kidsCollection = FirebaseFirestore.instance
          .collection('users')
          .doc(FirebaseAuth.instance.currentUser!.uid)
          .collection('child');

      kidsCollection.snapshots().listen((snapshot) {
        kids.value = snapshot.docs;
        isLoading.value = false;
      });
    } catch (e) {
      errorMessage.value = 'Something went wrong';
      isLoading.value = false;
    }
  }
}
