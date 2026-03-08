import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';

class AppCard extends StatelessWidget {
  final VoidCallback onPressed;
  final String text1;

  const AppCard({
    super.key,
    required this.onPressed,
    required this.text1,
  });

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    return SafeArea(
      child: SizedBox(
        width: screenWidth / 2.4,
        height: screenWidth / 2.35,
        child: TextButton(
          onPressed: onPressed,
          child: Container(
            decoration: BoxDecoration(
                color: const Color(0xff2c799e),
                borderRadius: BorderRadius.circular(20)),
            child: Center(
              child: AutoSizeText(
                textAlign: TextAlign.center,
                text1,
                style: const TextStyle(color: Colors.white, fontSize: 20),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
