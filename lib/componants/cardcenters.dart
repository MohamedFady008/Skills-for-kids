import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class CardCenters extends StatelessWidget {
  final String name;
  final String address;
  final String phone;

  const CardCenters({
    super.key,
    required this.name,
    required this.address,
    required this.phone,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
        margin: const EdgeInsets.all(10),
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
            color: const Color(0xff2c799e),
            borderRadius: BorderRadius.circular(20)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          mainAxisSize: MainAxisSize.min,
          children: [
            AutoSizeText(
              textDirection: TextDirection.rtl,
              maxLines: 4,
              maxFontSize: 20,
              minFontSize: 18,
              'الاسم: $name',
              style: const TextStyle(fontSize: 20, color: Colors.white),
            ),
            const Divider(color: Color(0xffffffff)),
            AutoSizeText(
              textDirection: TextDirection.rtl,
              maxLines: 2,
              maxFontSize: 20,
              minFontSize: 18,
              'العنوان: $address',
              style: const TextStyle(fontSize: 20, color: Colors.white),
            ),
            const Divider(color: Color(0xffffffff)),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              textDirection: TextDirection.rtl,
              children: [
                AutoSizeText(
                  textDirection: TextDirection.rtl,
                  maxFontSize: 20,
                  minFontSize: 18,
                  'رقم التليفون: $phone',
                  style: const TextStyle(fontSize: 20, color: Colors.white),
                ),
                IconButton(
                  onPressed: () {
                    Clipboard.setData(ClipboardData(text: phone));
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        backgroundColor: Color(0xff2c799e),
                        duration: Duration(milliseconds: 700),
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
