import 'package:flutter/material.dart';
import 'package:task_manager_app/core/theme/app_colors.dart';
import 'package:task_manager_app/core/widgets/app_button.dart';

class ErrorView extends StatelessWidget {
  const ErrorView({super.key, required this.message, required this.onRetry});

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SingleChildScrollView(
        child: Column(
          children: [
            const Icon(Icons.wifi_off, size: 48, color: AppColors.redColor),
            const SizedBox(height: 12),
            Text(
              message,
              textAlign: TextAlign.center,
              style: const TextStyle(color: AppColors.textColor),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: 220,
              child: AppButton(
                label: 'Try Again',
                height: 52,
                width: 220,
                backgroundColor: Colors.white,
                foregroundColor: AppColors.purpleColor,
                borderSide: BorderSide(width: 2, color: AppColors.borderColor),
                onPressed: onRetry,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
