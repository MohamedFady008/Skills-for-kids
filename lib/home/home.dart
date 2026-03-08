import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../about_us/about_us.dart';
import '../centers/centers.dart';
import '../componants/homebutton.dart';
import '../contact_us/contact_us.dart';
import 'home_controller.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    final HomeController controller = Get.put(HomeController());

    double screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: const Color(0xff0a1d26),
      appBar: AppBar(
        backgroundColor: const Color(0xff2c799e),
        title: const AutoSizeText(
          'Skills for Kids',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildProfileSection(screenWidth, controller),
            const SizedBox(height: 12),
            const AutoSizeText(
              'SKILLS | SERVICES',
              style: TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.w900,
              ),
            ),
            const SizedBox(height: 10),
            _buildButtonRow(),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileSection(double screenWidth, HomeController controller) {
    return Stack(
      children: [
        Column(
          children: [
            const SizedBox(height: 50),
            Container(
              height: screenWidth - 250,
              padding: const EdgeInsets.only(top: 30),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15),
                color: const Color(0xff2c799e),
              ),
              child: Center(
                child: Obx(() {
                  return Text(
                    '${controller.greeting.value}, ${controller.userName.value}',
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w800,
                      fontSize: 16,
                    ),
                  );
                }),
              ),
            ),
          ],
        ),
        Center(
          child: _buildProfileImage(controller),
        ),
      ],
    );
  }

  Widget _buildProfileImage(HomeController controller) {
    return Obx(() {
      return CircleAvatar(
        radius: 50,
        backgroundColor: Colors.white,
        child: controller.profileImageUrl.isNotEmpty
            ? CachedNetworkImage(
                imageUrl: controller.profileImageUrl.value,
                placeholder: (context, url) => const CircularProgressIndicator(
                  color: Colors.white,
                  strokeWidth: 0.5,
                ),
                errorWidget: (context, url, error) => const Icon(
                  Icons.error,
                  color: Colors.red,
                ),
                imageBuilder: (context, imageProvider) => CircleAvatar(
                  radius: 50,
                  backgroundImage: imageProvider,
                ),
              )
            : const Icon(
                Icons.person,
                color: Colors.grey,
                size: 50,
              ),
      );
    });
  }

  Widget _buildButtonRow() {
    return Row(
      children: [
        HomeButton(
          onPressed: () => Get.to(() => const Centers()),
          text: 'Centers',
          icon: Icons.local_hospital_rounded,
        ),
        const SizedBox(width: 10),
        HomeButton(
          onPressed: () => Get.to(() => const ContactUs()),
          text: 'Contact us',
          icon: Icons.quick_contacts_mail_rounded,
        ),
        const SizedBox(width: 10),
        HomeButton(
          onPressed: () => Get.to(() => const AboutUs()),
          text: 'About us',
          icon: Icons.help_rounded,
        ),
      ],
    );
  }
}
