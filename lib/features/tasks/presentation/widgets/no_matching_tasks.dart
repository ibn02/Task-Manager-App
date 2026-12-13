import 'package:flutter/material.dart';
import 'package:task_manager_app/core/widgets/app_button.dart';
import 'package:task_manager_app/core/theme/app_colors.dart';
import 'package:task_manager_app/core/widgets/text_view.dart';

// تظهر عندما لا يوجد ما يطابق البحث أو الفلتر
class NoMatchingTasks extends StatelessWidget {
  const NoMatchingTasks({super.key, required this.onClear});

  final VoidCallback onClear;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.topCenter,
      child: SingleChildScrollView(
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.fromLTRB(24, 32, 24, 32),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppColors.borderColor),
          ),
          child: Column(
            children: [
              Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  color: AppColors.softPurple,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: const Icon(Icons.search, color: AppColors.purpleColor),
              ),
              const SizedBox(height: 16),
              const TextsView(
                text: 'No matching tasks',
                fontSize: 20,
                fontColor: AppColors.textColor,
                fontWeight: FontWeight.w700,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 10),

              const TextsView(
                text: 'Try another title or clear your search.',
                fontSize: 14,
                textAlign: TextAlign.center,
                fontColor: AppColors.hintColor,
              ),
              const SizedBox(height: 12),
              AppButton(
                label: 'Clear Search',
                height: 52,
                width: 220,
                onPressed: onClear,
                backgroundColor: Colors.white,
                foregroundColor: AppColors.purpleColor,
                borderSide: BorderSide(
                  width: 2,
                  color: AppColors.borderColor,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
