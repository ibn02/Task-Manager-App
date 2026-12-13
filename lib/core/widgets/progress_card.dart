import 'package:flutter/material.dart';
import 'package:task_manager_app/core/theme/app_colors.dart';
import 'package:task_manager_app/core/widgets/text_view.dart';

class ProgressCard extends StatelessWidget {
  const ProgressCard({
    super.key,
    required this.completed,
    required this.total,
    required this.progress,
  });

  final int completed;
  final int total;
  final double progress;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 18, 16, 20),
      decoration: BoxDecoration(
        color: AppColors.softPurple,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              TextsView(
                text: '$completed of $total completed',
                fontSize: 18,
                fontColor: AppColors.textColor,
                fontWeight: FontWeight.w700,
              ),
              TextsView(
                text: '${(progress * 100).round()}%',
                fontSize: 13,
                fontColor: AppColors.purpleColor,
                fontWeight: FontWeight.w700,
              ),
            ],
          ),
          const SizedBox(height: 14),
          LinearProgressIndicator(
            value: progress,
            minHeight: 6,
            color: AppColors.purpleColor,
            backgroundColor: AppColors.trackPurple,
            borderRadius: BorderRadius.circular(4),
          ),
        ],
      ),
    );
  }
}
