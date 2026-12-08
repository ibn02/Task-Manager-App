import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:task_manager_app/core/theme/app_colors.dart';
import 'package:task_manager_app/features/tasks/domin/entity/task_model.dart';
import 'package:task_manager_app/features/tasks/presentation/cubit/task_cubit.dart';
import 'package:task_manager_app/features/tasks/presentation/cubit/task_state.dart';
import 'package:task_manager_app/features/tasks/presentation/widgets/add_task_dialog.dart';
import 'package:task_manager_app/features/tasks/presentation/widgets/app_button.dart';
import 'package:task_manager_app/features/tasks/presentation/widgets/delete_task_dialog.dart';
import 'package:task_manager_app/features/tasks/presentation/widgets/empty_task.dart';
import 'package:task_manager_app/features/tasks/presentation/widgets/no_matching_tasks.dart';
import 'package:task_manager_app/features/tasks/presentation/widgets/progress_card.dart';
import 'package:task_manager_app/features/tasks/presentation/widgets/task_filter_bar.dart';
import 'package:task_manager_app/features/tasks/presentation/widgets/task_list.dart';
import 'package:task_manager_app/features/tasks/presentation/widgets/task_search_field.dart';
import 'package:task_manager_app/features/tasks/presentation/widgets/tasks_header.dart';
import 'package:task_manager_app/features/tasks/presentation/widgets/error_view.dart';

class TaskScreen extends StatefulWidget {
  const TaskScreen({super.key});

  @override
  State<TaskScreen> createState() => _TaskScreenState();
}

class _TaskScreenState extends State<TaskScreen> {
  // للتحكم في نص حقل البحث (مثل مسحه)
  late final _searchController = TextEditingController(
    text: context.read<TaskCubit>().state.query,
  );

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _clearSearch() {
    _searchController.clear();
    context.read<TaskCubit>().clearSearch();
  }

  Future<void> _addTask(BuildContext context) async {
    final cubit = context.read<TaskCubit>();
    final messenger = ScaffoldMessenger.of(context);

    final title = await AddTaskDialog.show(context);
    if (title == null) return;

    final error = await cubit.addTask(title);
    messenger.showSnackBar(SnackBar(content: Text(error ?? 'Task added')));
  }

  Future<void> _deleteTask(BuildContext context, TaskModel task) async {
    final cubit = context.read<TaskCubit>();
    final confirmed = await DeleteTaskDialog.show(context, task.title);
    if (confirmed) cubit.deleteTask(task.id);
  }

  Widget _buildContent(BuildContext context, TaskState state) {
    final cubit = context.read<TaskCubit>();

    switch (state.status) {
      case TaskStatus.initial:
      case TaskStatus.loading:
        return const Center(
          child: CircularProgressIndicator(color: AppColors.purpleColor),
        );

      case TaskStatus.failure:
        return ErrorView(message: state.errorMessage, onRetry: cubit.loadTasks);

      case TaskStatus.success:
        if (state.tasks.isEmpty) {
          return EmptyTask(onAdd: () => _addTask(context));
        }
        if (state.visibleTasks.isEmpty) {
          return NoMatchingTasks(onClear: _clearSearch);
        }
        return TaskList(
          tasks: state.visibleTasks,
          onToggle: cubit.toggleTask,
          onDelete: (task) => _deleteTask(context, task),
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<TaskCubit>();

    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 16),
          child: BlocBuilder<TaskCubit, TaskState>(
            builder: (context, state) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const TasksHeader(),
                  const SizedBox(height: 16),
                  ProgressCard(
                    completed: state.completedCount,
                    total: state.tasks.length,
                    progress: state.progress,
                  ),
                  const SizedBox(height: 14),
                  TaskSearchField(
                    controller: _searchController,
                    onChanged: cubit.search,
                  ),
                  const SizedBox(height: 12),
                  TaskFilterBar(
                    selected: state.filter,
                    onSelected: cubit.changeFilter,
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: AppButton(
                          label: 'Check All',
                          onPressed: () =>
                              context.read<TaskCubit>().completeAll(),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: AppButton(
                          label: 'Uncheck All',
                          onPressed: () =>
                              context.read<TaskCubit>().unCompleteAll(),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),

                  Expanded(child: _buildContent(context, state)),
                ],
              );
            },
          ),
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
          child: BlocBuilder<TaskCubit, TaskState>(
            builder: (context, state) => AppButton(
              label: 'Add Task',
              icon: Icons.add,
              onPressed: state.status == TaskStatus.success
                  ? () => _addTask(context)
                  : null,
            ),
          ),
        ),
      ),
    );
  }
}
