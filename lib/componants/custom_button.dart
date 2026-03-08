import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {
  final VoidCallback onPressed;
  final String text;
  final IconData icon;
  const CustomButton(
      {super.key,
      required this.onPressed,
      required this.text,
      required this.icon});
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(
        top: 20,
        right: 20,
        left: 20,
      ),
      child: SizedBox(
        height: 50,
        child: TextButton(
            onPressed: onPressed,
            style: TextButton.styleFrom(
              backgroundColor: const Color(0xff2c799e),
            ),
            child: Row(
              children: [
                Icon(
                  icon,
                  color: Colors.white,
                ),
                const SizedBox(width: 5),
                AutoSizeText(
                  text,
                  style: const TextStyle(color: Colors.white, fontSize: 18),
                ),
              ],
            )),
      ),
    );
  }
}
