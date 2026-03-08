import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';

class AboutUs extends StatelessWidget {
  const AboutUs({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff0a1d26),
      appBar: AppBar(
        title: const Text(
          'About us',
          style: TextStyle(
            color: Color(0xffffffff),
          ),
        ),
        centerTitle: true,
        backgroundColor: const Color(0xff2c799e),
        leading: const BackButton(
          color: Color(0xffffffff),
        ),
      ),
      body: const Padding(
        padding: EdgeInsets.all(10),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              AutoSizeText(
                textDirection: TextDirection.rtl,
                maxFontSize: 20,
                minFontSize: 18,
                'هذا البرنامج هوا نتاج عمل فريق من طلاب كلية تربية خاصة جامعة مصر للعلوم والتكنولوجيا وذلك تحت اشراف.\n',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w800,
                  fontSize: 18,
                ),
              ),
              AutoSizeText(
                textDirection: TextDirection.rtl,
                maxFontSize: 20,
                minFontSize: 18,
                'دكتور بسمه بدر\nدكتور فاطمة الليثي \nعميد كلية دكتور شريف شاهين\n',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w800,
                  fontSize: 18,
                ),
              ),
              AutoSizeText(
                textDirection: TextDirection.rtl,
                maxFontSize: 20,
                minFontSize: 18,
                'فكرة المشروع:\nعبارة عن تطبيق مساعدة ولي الأمر والطفل والأخصائي يقدم التطبيق مقياس يمكن أن يتم الإجابة عنه بشكل مستمر لظهور النتيجة الأولية التي تظهر من خلالها  نقاط القوة والضعف لدى الطفل يقوم التطبيق  بإعطاء نصائح مخصصة للطفل بحالة الطفل وأنشطة مناسبة لنقاط القوة والضعف لدي الطفل مساعدة ولي  الأمر لتطوير مهارات طفله وتعليم مهارات جديدة\nيساعد في وضع برنامج مخصص للطفل يقدم للأخصائي مجموعة من الأنشطة لتطوير مهارات الطفل (التغذية الراجعة).\nسيتم توفير اسماء مراكز تقدم  رعاية لذوي الإحتياجات  الخاصة.\n',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w800,
                  fontSize: 18,
                ),
              ),
              AutoSizeText(
                textDirection: TextDirection.rtl,
                maxFontSize: 20,
                minFontSize: 18,
                'هدف من المشروع:\nنظرا لطول الإختبار وصعوبة تطبيقه “بالنسة للأهل” وعدم توافر المقياس تكنولوجيا لذلك يتمثل الهدف العام في تسهيل تطبيق مقياس السلوك التكيفي على ولي الأمر والأخصائي وتوفير أنشطة\n-ﺗﺤﻮﻳﻞ اﻟﺘﻘﻴﻴﻤﺎت الورقية إلى تقييمات الإكترونية.\nتسهيل عملية التقييم و التدخل بشكل اسرع.\n-زيادة الوعي بحاله الطفل اكثر من السابق.\n-تحديد نقاط القوة و الضعف.\n-استمراية التقييم في اكثر من مكان.\n',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w800,
                  fontSize: 18,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
