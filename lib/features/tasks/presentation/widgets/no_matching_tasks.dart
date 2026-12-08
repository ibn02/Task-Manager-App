import 'package:flutter/material.dart';
import 'package:task_manager_app/core/theme/app_colors.dart';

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
              const Text(
                'No matching tasks',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textColor,
                ),
              ),
              const SizedBox(height: 10),
              const Text(
                'Try another title or clear your search.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 14, color: AppColors.hintColor),
              ),
              const SizedBox(height: 12),
              SizedBox(
                width: 220,
                height: 52,
                child: OutlinedButton(
                  onPressed: onClear,
                  style: OutlinedButton.styleFrom(
                    foregroundColor: AppColors.purpleColor,
                    side: const BorderSide(color: AppColors.borderColor),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                  child: const Text(
                    'Clear Search',
                    style: TextStyle(fontWeight: FontWeight.w600),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
