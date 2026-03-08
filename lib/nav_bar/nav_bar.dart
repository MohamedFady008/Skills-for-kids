import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_nav_bar/google_nav_bar.dart';

import '../child_data/child_data.dart';
import '../evaluation/evaluation.dart';
import '../home/home.dart';
import '../settings/settings.dart';
import 'nav_bar_controller.dart';

class NavBar extends StatelessWidget {
  const NavBar({super.key});

  final List<Widget> _pages = const [
    Home(),
    ChildData(),
    Evaluation(),
    Settings()
  ];

  @override
  Widget build(BuildContext context) {
    final NavigationController navigationController =
        Get.put(NavigationController());

    return Scaffold(
      backgroundColor: const Color(0xff1b4b62),
      body: Obx(() => _pages[navigationController.selectedIndex.value]),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 20),
        child: GNav(
          gap: 4,
          color: Colors.white,
          activeColor: Colors.white,
          tabBackgroundColor: const Color(0xff2c799e),
          padding: const EdgeInsets.all(12),
          onTabChange: navigationController.navigate,
          tabs: const [
            GButton(
              icon: Icons.home,
              text: 'Home',
            ),
            GButton(
              icon: Icons.read_more_rounded,
              text: 'Exams',
            ),
            GButton(
              icon: Icons.rule_rounded,
              text: 'Evaluation',
            ),
            GButton(
              icon: Icons.settings,
              text: 'Settings',
            ),
          ],
        ),
      ),
    );
  }
}
