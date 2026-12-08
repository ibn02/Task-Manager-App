import 'package:flutter/material.dart';
import 'package:task_manager_app/core/theme/app_colors.dart';

import 'package:task_manager_app/features/tasks/presentation/widgets/app_button.dart';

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
              const Text(
                'No tasks yet',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textColor,
                ),
              ),
              const SizedBox(height: 10),
              const Text(
                'Add a task to start your list.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 14, color: AppColors.hintColor),
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: 220,
                child: AppButton(
                  label: 'Add Task',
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
