import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../auth/login/login.dart';
import '../componants/custom_button.dart';
import '../profile/profile.dart';

class Settings extends StatelessWidget {
  const Settings({super.key});

  Future<void> _logout() async {
    try {
      await FirebaseAuth.instance.signOut();
      Get.offAll(() => const Login());
    } catch (e) {
      // Handle sign-out error
    }
  }

  void _showLogoutDialog(BuildContext context) {
    Get.defaultDialog(
      backgroundColor: const Color(0xff0a1d26),
      titleStyle: const TextStyle(color: Color(0xffffffff)),
      cancelTextColor: const Color(0xffffffff),
      confirmTextColor: const Color(0xffffffff),
      buttonColor: const Color(0xff2c799e),
      middleTextStyle: const TextStyle(color: Color(0xffffffff)),
      title: "Logout",
      middleText: "Are you sure you want to logout?",
      textCancel: "No",
      textConfirm: "Yes",
      onConfirm: () {
        _logout();
        Get.back();
      },
      onCancel: () {
        Get.back();
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(top: 50),
      color: const Color(0xff0a1d26),
      child: Column(
        children: [
          CustomButton(
            onPressed: () {
              Get.to(() => const Profile());
            },
            text: 'Personal Data',
            icon: Icons.person,
          ),
          CustomButton(
            onPressed: () {
              _showLogoutDialog(context);
            },
            text: 'Logout',
            icon: Icons.exit_to_app_rounded,
          ),
        ],
      ),
    );
  }
}
