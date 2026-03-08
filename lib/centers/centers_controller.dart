import 'package:get/get.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class CentersController extends GetxController {
  final centersList = <QueryDocumentSnapshot>[].obs;
  final isLoading = true.obs;

  @override
  void onInit() {
    super.onInit();
    fetchCenters();
  }

  void fetchCenters() async {
    try {
      QuerySnapshot querySnapshot =
          await FirebaseFirestore.instance.collection('centers').get();
      centersList.value = querySnapshot.docs;
    } catch (e) {
      // Handle error
    } finally {
      isLoading.value = false;
    }
  }
}
