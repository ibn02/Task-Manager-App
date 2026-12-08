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
    final title = await AddTaskDialog.show(context);
    if (title != null) cubit.addTask(title);
  }

  Future<void> _deleteTask(BuildContext context, TaskModel task) async {
    final cubit = context.read<TaskCubit>();
    final confirmed = await DeleteTaskDialog.show(context, task.title);
    if (confirmed) cubit.deleteTask(task.id);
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
              final visible = state.visibleTasks;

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
                  Expanded(
                    child: state.tasks.isEmpty
                        ? EmptyTask(onAdd: () => _addTask(context))
                        : visible.isEmpty
                        ? NoMatchingTasks(onClear: _clearSearch)
                        : TaskList(
                            tasks: visible,
                            onToggle: cubit.toggleTask,
                            onDelete: (task) => _deleteTask(context, task),
                          ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
          child: AppButton(
            label: 'Add Task',
            icon: Icons.add,
            onPressed: () => _addTask(context),
          ),
        ),
      ),
    );
  }
}
