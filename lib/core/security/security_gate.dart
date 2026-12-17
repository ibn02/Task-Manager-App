import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:task_manager_app/features/tasks/presentation/cubit/security_cubit.dart';
import 'package:task_manager_app/core/security/security_policy.dart';

class SecurityGate extends StatelessWidget {
  const SecurityGate({
    super.key,
    required this.child,
    required this.onAllowed,
    required this.onVpnDetected,
  });

  final Widget child;
  final VoidCallback onAllowed; // يُستدعى لمن التطبيق يصير مسموح
  final VoidCallback onVpnDetected; // يُستدعى لمن الـ VPN يشتغل

  @override
  Widget build(BuildContext context) {
    return MultiBlocListener(
      listeners: [
        // 1) الـ VPN اشتغل: رجّع المستخدم لشاشة الـ Login
        BlocListener<SecurityCubit, SecurityState>(
          listenWhen: (previous, current) => !previous.isVpn && current.isVpn,
          listener: (context, state) {
            if (SecurityPolicy.redirectToLoginOnVpn) onVpnDetected();
          },
        ),
        // 2) الفحص خلص والجهاز مسموح: ابدأ تحميل المهام
        BlocListener<SecurityCubit, SecurityState>(
          listenWhen: (previous, current) =>
              !previous.canUseApp && current.canUseApp,
          listener: (context, state) => onAllowed(),
        ),
      ],
      child: BlocBuilder<SecurityCubit, SecurityState>(
        builder: (context, state) {
          // أثناء الفحص الأولي
          if (state.isChecking) {
            return const Scaffold(
              body: Center(child: CircularProgressIndicator()),
            );
          }

          if (state.isRooted && SecurityPolicy.blockOnRoot) {
            return const _BlockedScreen(
              icon: Icons.gpp_bad_outlined,
              title: 'Rooted device detected',
              message:
                  'For your security, this app cannot run on rooted devices.',
            );
          }

          if (state.isVpn && SecurityPolicy.blockOnVpn) {
            return const _BlockedScreen(
              icon: Icons.vpn_lock_outlined,
              title: 'VPN detected',
              message: 'Please turn off your VPN to continue using the app.',
            );
          }

          // تحذير VPN (التطبيق يشتغل، والدخول ممنوع من شاشة الـ Login)
          return Column(
            children: [
              Expanded(child: child),
              if (state.isVpn)
                Material(
                  color: Colors.orange.shade800,
                  child: SafeArea(
                    top: false,
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      child: const Text(
                        'VPN detected. Turn it off to continue.',
                        textAlign: TextAlign.center,
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}

class _BlockedScreen extends StatelessWidget {
  const _BlockedScreen({
    required this.icon,
    required this.title,
    required this.message,
  });

  final IconData icon;
  final String title;
  final String message;

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false, // زر الرجوع ما يشتغل
      child: Scaffold(
        body: SafeArea(
          child: Center(
            child: Padding(
              padding: const EdgeInsets.all(32),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(icon, size: 72, color: Colors.red.shade700),
                  const SizedBox(height: 16),
                  Text(
                    title,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    message,
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontSize: 15),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
