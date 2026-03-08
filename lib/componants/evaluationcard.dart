import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';

class EvaluationCard extends StatelessWidget {
  final String examName;
  final int score;
  final String evaluation;

  const EvaluationCard({
    super.key,
    required this.examName,
    required this.score,
    required this.evaluation,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(25),
        color: const Color(0xff2c799e),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        mainAxisSize: MainAxisSize.min,
        children: [
          AutoSizeText(
            'اسم الاختبار: $examName',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.w800,
            ),
          ),
          const Divider(color: Color(0xffffffff)),
          AutoSizeText(
            'النتيجة: $score',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.w800,
            ),
          ),
          const Divider(color: Color(0xffffffff)),
          AutoSizeText(
            'التقييم: $evaluation',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.w800,
            ),
          ),
        ],
      ),
    );
  }
}
