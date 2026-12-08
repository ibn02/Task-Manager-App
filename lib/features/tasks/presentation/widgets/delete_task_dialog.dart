import 'package:flutter/material.dart';
import 'package:task_manager_app/core/theme/app_colors.dart';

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
    final buttonShape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(14),
    );

    return Dialog(
      backgroundColor: Colors.white,
      insetPadding: const EdgeInsets.symmetric(horizontal: 28, vertical: 24),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(22),
      ),
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Delete task?',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w700,
                color: AppColors.textColor,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              '“$title” will be removed from your list.',
              style: const TextStyle(
                fontSize: 14,
                height: 1.4,
                color: AppColors.hintColor,
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => Navigator.pop(context, false),
                    style: OutlinedButton.styleFrom(
                      minimumSize: const Size.fromHeight(50),
                      foregroundColor: AppColors.purpleColor,
                      side: const BorderSide(color: AppColors.borderColor),
                      shape: buttonShape,
                    ),
                    child: const Text('Cancel'),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: FilledButton(
                    onPressed: () => Navigator.pop(context, true),
                    style: FilledButton.styleFrom(
                      minimumSize: const Size.fromHeight(50),
                      backgroundColor: AppColors.redColor,
                      foregroundColor: Colors.white,
                      shape: buttonShape,
                    ),
                    child: const Text('Delete'),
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
