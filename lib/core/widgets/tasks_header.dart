import 'package:flutter/material.dart';
import 'package:task_manager_app/core/theme/app_colors.dart';
import 'package:task_manager_app/core/widgets/task_manager_mark_view.dart';
import 'package:task_manager_app/core/widgets/text_view.dart';

class TasksHeader extends StatelessWidget {
  const TasksHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Expanded(
          child: TextsView(
            text: 'My Tasks',
            fontSize: 32,
            fontColor: AppColors.textColor,
            fontWeight: FontWeight.w800,
          ),
        ),

        TaskManagerMarkView(size: 42),
      ],
    );
  }
}
