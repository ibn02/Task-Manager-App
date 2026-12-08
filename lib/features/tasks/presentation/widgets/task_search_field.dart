import 'package:flutter/material.dart';
import 'package:task_manager_app/core/theme/app_colors.dart';

class TaskSearchField extends StatelessWidget {
  const TaskSearchField({
    super.key,
    required this.controller,
    required this.onChanged,
  });

  final TextEditingController controller;
  final ValueChanged<String> onChanged;

  OutlineInputBorder _border(Color color) => OutlineInputBorder(
    borderRadius: BorderRadius.circular(14),
    borderSide: BorderSide(color: color),
  );

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      onChanged: onChanged,
      decoration: InputDecoration(
        hintText: 'Search task titles',
        hintStyle: const TextStyle(color: AppColors.hintColor, fontSize: 14),
        prefixIcon: const Icon(Icons.search, color: AppColors.hintColor),
        filled: true,
        fillColor: Colors.white,
        enabledBorder: _border(AppColors.borderColor),
        focusedBorder: _border(AppColors.purpleColor),
      ),
    );
  }
}
