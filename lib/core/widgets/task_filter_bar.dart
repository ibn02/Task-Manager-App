import 'package:flutter/material.dart';
import 'package:task_manager_app/core/theme/app_colors.dart';
import 'package:task_manager_app/features/tasks/domin/entity/task_filter.dart';

class TaskFilterBar extends StatelessWidget {
  const TaskFilterBar({
    super.key,
    required this.selected,
    required this.onSelected,
  });

  final TaskFilter selected;
  final ValueChanged<TaskFilter> onSelected;

  @override
  Widget build(BuildContext context) {
    const labels = ['All', 'Pending', 'Completed'];

    return Row(
      children: [
        for (final filter in TaskFilter.values) ...[
          if (filter != TaskFilter.all) const SizedBox(width: 8),
          Expanded(
            child: OutlinedButton(
              onPressed: () => onSelected(filter),
              style: OutlinedButton.styleFrom(
                padding: EdgeInsets.zero,
                minimumSize: const Size.fromHeight(44),
                backgroundColor: selected == filter
                    ? AppColors.softPurple
                    : Colors.white,
                foregroundColor: selected == filter
                    ? AppColors.purpleColor
                    : AppColors.hintColor,
                side: BorderSide(
                  color: selected == filter
                      ? AppColors.softPurple
                      : AppColors.borderColor,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: Text(labels[filter.index]),
            ),
          ),
        ],
      ],
    );
  }
}
