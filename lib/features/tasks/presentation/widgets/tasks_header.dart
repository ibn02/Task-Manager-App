import 'package:flutter/material.dart';
import 'package:task_manager_app/core/theme/app_colors.dart';

class TasksHeader extends StatelessWidget {
  const TasksHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Expanded(
          child: Text(
            'My Tasks',
            style: TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.w800,
              color: AppColors.textColor,
            ),
          ),
        ),
        Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            color: AppColors.purpleColor,
            borderRadius: BorderRadius.circular(13),
          ),
          child: const Icon(Icons.check_box_outlined, color: Colors.white),
        ),
      ],
    );
  }
}
