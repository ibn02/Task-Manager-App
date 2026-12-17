import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:task_manager_app/core/theme/app_colors.dart';
import 'package:task_manager_app/core/utils/page_transation.dart';
import 'package:task_manager_app/core/utils/validators.dart';
import 'package:task_manager_app/features/tasks/presentation/cubit/security_cubit.dart';
import 'package:task_manager_app/features/tasks/presentation/view/task_screen.dart';
import 'package:task_manager_app/core/widgets/app_button.dart';
import 'package:task_manager_app/core/widgets/task_manager_mark_view.dart';
import 'package:task_manager_app/core/widgets/text_field_view.dart';
import 'package:task_manager_app/core/widgets/text_view.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  bool _submitted = false;

  void _login() {
    if (context.read<SecurityCubit>().state.isVpn) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Turn off your VPN to sign in.')),
      );
      return;
    }

    setState(() => _submitted = true);
    if (!_formKey.currentState!.validate()) return;

    Navigator.pushReplacement(
      context,
      PageTransitions.createRoute(const TaskScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isVpn = context.watch<SecurityCubit>().state.isVpn;
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Center(
                child: ConstrainedBox(
                  constraints: BoxConstraints(maxWidth: 500),
                  child: Form(
                    key: _formKey,
                    autovalidateMode: _submitted
                        ? AutovalidateMode.onUserInteraction
                        : AutovalidateMode.disabled,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Align(
                          alignment: Alignment.centerLeft,
                          child: TaskManagerMarkView(size: 52),
                        ),
                        const SizedBox(height: 10),
                        TextsView(
                          text: "Log In",
                          fontSize: 38,
                          fontColor: AppColors.textColor,
                          fontWeight: FontWeight.w700,
                        ),
                        const SizedBox(height: 10),
                        TextsView(
                          text: "Enter your email and password to continue.",
                          fontSize: 15,
                          fontColor: AppColors.subtitleColor,
                          fontWeight: FontWeight.w400,
                        ),
                        const SizedBox(height: 18),
                        TextFieldView(
                          label: 'Email',
                          hint: 'name@example.com',
                          validator: Validators.email,
                        ),
                        const SizedBox(height: 15),
                        TextFieldView(
                          label: 'Password',
                          hint: 'Enter your password',
                          isPassword: true,
                          validator: Validators.password,
                        ),
                        const SizedBox(height: 25),
                        AppButton(
                          label: "Log In",
                          onPressed: isVpn ? null : _login,
                          height: 52,
                          width: double.infinity,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
