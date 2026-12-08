import 'package:flutter/material.dart';
import 'package:task_manager_app/core/theme/app_colors.dart';

class TaskManagerMarkView extends StatelessWidget {
  final double mainWidth;
  final double mainHeight;
  final double innerWidth;
  final double innerHeight;
  final double? iconSize;
  final double mainPadding;
  final double borderRadius;
  const TaskManagerMarkView({
    super.key,
    required this.mainWidth,
    required this.mainHeight,
    required this.borderRadius,
    required this.innerWidth,
    required this.innerHeight,
    this.iconSize,
    this.mainPadding = 20,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(mainPadding),
      width: mainHeight,
      height: mainHeight,
      decoration: BoxDecoration(
        color: AppColors.purpleColor,
        borderRadius: BorderRadius.circular(borderRadius),
      ),
      child: Container(
        width: innerWidth,
        height: innerHeight,
        decoration: BoxDecoration(
          border: Border.all(
            width: 2.5,
            style: BorderStyle.solid,
            color: Colors.white,
          ),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Center(
          child: SizedBox(
            width: innerWidth,
            height: innerHeight,
            child: Icon(
              Icons.check,
              size: iconSize,
              color: Colors.white,
              fontWeight: FontWeight.w900,
            ),
          ),
        ),
      ),
    );
  }
}
