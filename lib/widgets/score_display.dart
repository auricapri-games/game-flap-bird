import 'package:flutter/material.dart';

import '../ds/app_colors.dart';

class ScoreDisplay extends StatelessWidget {
  const ScoreDisplay({
    super.key,
    required this.score,
    this.fontSize = 32,
  });

  final int score;
  final double fontSize;

  @override
  Widget build(BuildContext context) => Text(
        '$score',
        style: TextStyle(
          color: AppColors.text,
          fontSize: fontSize,
          fontWeight: FontWeight.bold,
          shadows: const [
            Shadow(blurRadius: 6, color: Colors.black87),
            Shadow(blurRadius: 2, color: Colors.black),
          ],
        ),
      );
}
