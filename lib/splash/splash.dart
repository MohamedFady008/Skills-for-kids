import 'package:auto_size_text/auto_size_text.dart';
import 'package:client_app/splash/splash_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Splash extends StatelessWidget {
  const Splash({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(SplashController());

    return Scaffold(
      backgroundColor: const Color(0xff1b4b62),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Stack(
          children: [
            const Center(child: Image(image: AssetImage('assets/logo.png'))),
            Center(
              child: Column(
                children: [
                  const Spacer(),
                  const AutoSizeText(
                    'Powered by',
                    style: TextStyle(fontSize: 14, color: Colors.white),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset(
                        'assets/image.png',
                        width: 20,
                        height: 20,
                      ),
                      const SizedBox(width: 5),
                      const AutoSizeText(
                        'Mo Enterprise',
                        style: TextStyle(fontSize: 16, color: Colors.white),
                      ),
                    ],
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
