import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';

class HomeController extends GetxController {
  var profileImageUrl = ''.obs;
  var greeting = ''.obs;
  var userName = ''.obs;

  @override
  void onInit() {
    super.onInit();
    fetchProfileImage();
    updateGreeting();
  }

  Future<void> fetchProfileImage() async {
    try {
      final userId = FirebaseAuth.instance.currentUser?.uid;
      final snapshot = await FirebaseFirestore.instance
          .collection('users')
          .doc(userId)
          .get();

      if (snapshot.exists) {
        final data = snapshot.data();
        profileImageUrl.value = data?['profileImageUrl'] ?? '';
        userName.value = data?['name'] ?? 'User';
      }
    } catch (e) {
      debugPrint('Error fetching user data: $e');
    }
  }

  void updateGreeting() {
    int hour = DateTime.now().hour;
    if (hour > 5 && hour < 12) {
      greeting.value = 'Good Morning';
    } else if (hour >= 12 && hour < 18) {
      greeting.value = 'Good Afternoon';
    } else {
      greeting.value = 'Good Evening';
    }
  }
}
