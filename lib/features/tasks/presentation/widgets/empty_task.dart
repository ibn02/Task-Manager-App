import 'package:flutter/material.dart';
import 'package:task_manager_app/core/theme/app_colors.dart';
import 'package:task_manager_app/core/widgets/app_button.dart';
import 'package:task_manager_app/core/widgets/text_view.dart';

class EmptyTask extends StatelessWidget {
  const EmptyTask({super.key, required this.onAdd});

  final VoidCallback onAdd;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.topCenter,
      child: SingleChildScrollView(
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.fromLTRB(24, 40, 24, 40),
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
                child: const Icon(
                  Icons.assignment_outlined,
                  color: AppColors.purpleColor,
                ),
              ),
              const SizedBox(height: 16),
              const TextsView(
                text: 'No tasks yet',
                fontSize: 20,
                fontColor: AppColors.textColor,
                fontWeight: FontWeight.w700,
              ),
              const SizedBox(height: 10),
              const TextsView(
                text: 'Add a task to start your list.',
                fontSize: 14,
                fontColor: AppColors.hintColor,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: 220,
                child: AppButton(
                  label: 'Add Task',height: 52,width: double.infinity,
                  icon: Icons.add,
                  onPressed: onAdd,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
