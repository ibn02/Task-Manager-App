import 'package:flutter/material.dart';
import 'package:task_manager_app/core/theme/app_colors.dart';

class TaskManagerMarkView extends StatelessWidget {
  final double size;

  const TaskManagerMarkView({super.key, required this.size});

  @override
  Widget build(BuildContext context) {
    final double iconSize = size * 0.558;
    final double radius = size * 0.288;
    final double borderWidth = iconSize * 0.086;
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: AppColors.purpleColor,
        borderRadius: BorderRadius.circular(radius),
      ),
      child: Center(
        child: Container(
          width: iconSize,
          height: iconSize,
          decoration: BoxDecoration(
            border: Border.all(
              width: borderWidth,
              style: BorderStyle.solid,
              color: Colors.white,
            ),
            borderRadius: BorderRadius.circular(iconSize * 0.28),
          ),
          child: Icon(Icons.check, color: Colors.white, size: iconSize * 0.55),
        ),
      ),
    );
  }
}
