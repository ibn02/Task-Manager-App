import 'package:flutter/material.dart';
import 'package:task_manager_app/core/network/app_network_image.dart';
import 'package:task_manager_app/core/theme/app_colors.dart';
import 'package:task_manager_app/features/tasks/domin/entity/task_model.dart';

// كرت مهمة واحدة
class TaskTile extends StatelessWidget {
  const TaskTile({
    super.key,
    required this.task,
    required this.onToggle,
    required this.onDelete,
  });

  final TaskModel task;
  final VoidCallback onToggle;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final hasImage = task.imageUrl != null;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
      decoration: BoxDecoration(
        color: task.isCompleted ? AppColors.doneCardColor : Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.borderColor),
      ),
      clipBehavior: Clip.antiAlias,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onToggle,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 6),
            child: Row(
              children: [
                // دائرة الإكمال
                AnimatedSwitcher(
                  duration: const Duration(milliseconds: 300),
                  transitionBuilder: (child, animation) {
                    return ScaleTransition(scale: animation, child: child);
                  },
                  child: task.isCompleted
                      ? Container(
                          key: const ValueKey('completed'),
                          width: 26,
                          height: 26,
                          decoration: const BoxDecoration(
                            color: AppColors.purpleColor,
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.check_rounded,
                            color: Colors.white,
                            size: 18,
                          ),
                        )
                      : Container(
                          key: const ValueKey('pending'),
                          width: 26,
                          height: 26,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: AppColors.hintColor,
                              width: 1.5,
                            ),
                          ),
                        ),
                ),

                // صورة المهمة (تظهر فقط لو في رابط)
                if (hasImage) ...[
                  const SizedBox(width: 8),
                  AppNetworkImage(
                    url: task.imageUrl!,
                    width: 44,
                    height: 44,
                    borderRadius: 12,
                  ),
                  const SizedBox(width: 10),
                ] else
                  const SizedBox(width: 4),

                // عنوان المهمة
                Expanded(
                  child: AnimatedDefaultTextStyle(
                    duration: const Duration(milliseconds: 300),
                    curve: Curves.easeInOut,
                    style: TextStyle(
                      fontSize: 14,
                      fontFamily: 'Inter',
                      color: task.isCompleted
                          ? AppColors.hintColor
                          : AppColors.textColor,
                      decoration: task.isCompleted
                          ? TextDecoration.lineThrough
                          : TextDecoration.none,
                    ),
                    child: Text(
                      task.title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ),

                // زر الحذف
                IconButton(
                  onPressed: onDelete,
                  icon: const Icon(
                    Icons.delete,
                    size: 20,
                    color: AppColors.hintColor,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
