import 'package:flutter/material.dart';
import 'package:task_manager_app/core/theme/app_colors.dart';
import 'package:task_manager_app/features/tasks/presentation/view/login_screen.dart';
import 'package:task_manager_app/core/widgets/task_manager_mark_view.dart';
import 'package:task_manager_app/core/widgets/text_view.dart';
import 'package:task_manager_app/core/utils/page_transation.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 3), () {
      if (!mounted) return;

      Navigator.pushReplacement(
        context,
        PageTransitions.createRoute(const LoginScreen()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              TaskManagerMarkView(size: 76),
              SizedBox(height: 10),
              TextsView(
                text: "Task Manager",
                fontSize: 36,
                fontColor: AppColors.textColor,
                fontWeight: FontWeight.w700,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
