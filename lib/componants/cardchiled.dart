import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';

class ChildCard extends StatelessWidget {
  final VoidCallback onPressed;
  final String text1;
  final String text2;

  const ChildCard({
    super.key,
    required this.onPressed,
    required this.text1,
    required this.text2,
  });

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    return SafeArea(
      child: TextButton(
        onPressed: onPressed,
        child: Container(
          width: screenWidth / 2.4,
          height: screenWidth / 2.35,
          decoration: BoxDecoration(
              color: const Color(0xff2c799e),
              borderRadius: BorderRadius.circular(20)),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              Center(
                child: AutoSizeText(
                  textAlign: TextAlign.center,
                  text1,
                  maxLines: 4,
                  style: const TextStyle(fontSize: 18, color: Colors.white),
                ),
              ),
              Center(
                child: AutoSizeText(
                  'Age: $text2',
                  style: const TextStyle(fontSize: 18, color: Colors.white),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
