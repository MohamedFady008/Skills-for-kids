import 'package:flutter/material.dart';
import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/services.dart';

class CardContact extends StatelessWidget {
  final String name;
  final String email;
  final String phone;

  const CardContact({
    super.key,
    required this.name,
    required this.email,
    required this.phone,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
        margin: const EdgeInsets.all(10),
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: const Color(0xff2c799e),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            AutoSizeText(
              maxLines: 4,
              maxFontSize: 20,
              minFontSize: 16,
              'Name: $name',
              style: const TextStyle(fontSize: 20, color: Colors.white),
            ),
            const Divider(color: Color(0xffffffff)),
            AutoSizeText(
              maxFontSize: 20,
              minFontSize: 16,
              'Email: $email',
              style: const TextStyle(fontSize: 20, color: Colors.white),
            ),
            const Divider(color: Color(0xffffffff)),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                AutoSizeText(
                  maxFontSize: 20,
                  minFontSize: 16,
                  'Phone: $phone',
                  style: const TextStyle(fontSize: 20, color: Colors.white),
                ),
                IconButton(
                  onPressed: () {
                    Clipboard.setData(ClipboardData(text: phone));
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        backgroundColor: Color(0xff2c799e),
                        content: AutoSizeText(
                          'Phone number copied to clipboard',
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                    );
                  },
                  icon: const Icon(
                    Icons.copy,
                    color: Color(0xffffffff),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
