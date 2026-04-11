import 'package:flutter/material.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';

import '../colors/app_colors.dart';

class AnimatedProgressWidget extends StatelessWidget {
  final double percent;
  final String text;

  const AnimatedProgressWidget({
    super.key,
    required this.percent,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    final themCtx = Theme.of(context);

    return CircularPercentIndicator(
      radius: 48,
      lineWidth: 10,
      percent: percent,
      animation: true,
      animationDuration: 1200,
      circularStrokeCap: CircularStrokeCap.round,
      backgroundColor: AppColors.progressBg,
      progressColor: AppColors.primary,
      center: Text(
        text,
        style: themCtx.textTheme.titleMedium?.copyWith(
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}