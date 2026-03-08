import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';

class Question extends StatelessWidget {
  final String text;
  const Question({super.key, required this.text});
  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    return Container(
      height: screenWidth * .4,
      width: screenWidth * .7,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(25),
        color: Colors.white,
        boxShadow: const [
          BoxShadow(
              color: Colors.grey,
              blurRadius: 5,
              spreadRadius: 2,
              offset: Offset(0, 3)),
        ],
      ),
      child: Center(
        child: AutoSizeText(
          textAlign: TextAlign.center,
          text,
        ),
      ),
    );
  }
}
