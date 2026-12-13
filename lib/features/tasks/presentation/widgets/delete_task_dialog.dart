import 'package:flutter/material.dart';
import 'package:task_manager_app/core/widgets/app_button.dart';
import 'package:task_manager_app/core/theme/app_colors.dart';
import 'package:task_manager_app/core/widgets/text_view.dart';

// ترجع true عند الضغط على Delete
class DeleteTaskDialog extends StatelessWidget {
  const DeleteTaskDialog({super.key, required this.title});

  final String title;

  // يفتح النافذة ويرجع true إذا وافق المستخدم على الحذف
  static Future<bool> show(BuildContext context, String title) async {
    final result = await showDialog<bool>(
      context: context,
      builder: (_) => DeleteTaskDialog(title: title),
    );
    return result ?? false;
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.white,
      insetPadding: const EdgeInsets.symmetric(horizontal: 28, vertical: 24),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const TextsView(
              text: 'Delete task?',
              fontSize: 22,
              fontColor: AppColors.textColor,
              fontWeight: FontWeight.w700,
            ),
            const SizedBox(height: 12),
            TextsView(
              text: '“$title” will be removed from your list.',
              fontSize: 14,
              fontColor: AppColors.hintColor,
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: AppButton(
                    label: 'Cancel',
                    height: 52,
                    width: 135,
                    onPressed: () => Navigator.pop(context, false),
                    backgroundColor: Colors.white,
                    foregroundColor: AppColors.purpleColor,
                    borderSide: BorderSide(
                      width: 2,
                      color: AppColors.borderColor,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: AppButton(
                    label: 'Delete',
                    height: 52,
                    width: 135,
                    onPressed: () => Navigator.pop(context, true),
                    backgroundColor: AppColors.redColor,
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
