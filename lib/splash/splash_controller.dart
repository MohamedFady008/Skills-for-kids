import 'dart:async';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';

import '../auth/login/login.dart';
import '../home/home_controller.dart';
import '../nav_bar/nav_bar.dart';

class SplashController extends GetxController {
  final Rx<User?> currentUser = Rx<User?>(FirebaseAuth.instance.currentUser);
  static const int splashDuration = 3000;
  final homeController = Get.put(HomeController());

  @override
  void onInit() {
    super.onInit();
    homeController.onInit();
    Timer(
      const Duration(milliseconds: splashDuration),
      () => Get.off(
          () => currentUser.value != null ? const NavBar() : const Login()),
    );
  }
}
