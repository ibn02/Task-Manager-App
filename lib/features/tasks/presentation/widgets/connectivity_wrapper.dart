import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:task_manager_app/core/network/connectivity_cubit.dart';
import 'package:task_manager_app/features/tasks/presentation/cubit/task_cubit.dart';

class ConnectivityWrapper extends StatelessWidget {
  const ConnectivityWrapper({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return BlocListener<ConnectivityCubit, bool>(
      listenWhen: (previous, current) => previous != current,
      listener: (context, isConnected) {
        if (isConnected) {
          // رجع الإنترنت: حدّث المهام من الـ API
          context.read<TaskCubit>().loadTasks();
        }
      },
      child: Column(
        children: [
          Expanded(child: child),
          BlocBuilder<ConnectivityCubit, bool>(
            builder: (context, isConnected) {
              return AnimatedSize(
                duration: const Duration(milliseconds: 250),
                child: isConnected
                    ? const SizedBox(width: double.infinity)
                    : Material(
                        color: Colors.red.shade700,
                        child: SafeArea(
                          top: false,
                          child: Container(
                            width: double.infinity,
                            padding: const EdgeInsets.symmetric(vertical: 8),
                            child: const Text(
                              'No internet connection. Showing saved data.',
                              textAlign: TextAlign.center,
                              style: TextStyle(color: Colors.white),
                            ),
                          ),
                        ),
                      ),
              );
            },
          ),
        ],
      ),
    );
  }
}
