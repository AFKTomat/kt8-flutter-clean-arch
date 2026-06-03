import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/task_bloc.dart';
import '../widgets/add_task_dialog.dart';
import '../widgets/task_list_item.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Задачи'),
        centerTitle: true,
      ),
      body: BlocConsumer<TaskBloc, TaskState>(
        listener: (context, state) {
          if (state.errorMessage.isNotEmpty) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.errorMessage)),
            );
          }
        },
        builder: (context, state) {
          if (state.status == TaskStatus.loading &&
              state.tasks.isEmpty) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state.status == TaskStatus.failure &&
              state.tasks.isEmpty) {
            return Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(state.errorMessage),
                  const SizedBox(height: 16),
                  FilledButton(
                    onPressed: () =>
                        context.read<TaskBloc>().add(const LoadTasksEvent()),
                    child: const Text('Повторить'),
                  ),
                ],
              ),
            );
          }

          if (state.tasks.isEmpty) {
            return const Center(
              child: Text(
                'Список пуст.\nНажмите + чтобы добавить задачу.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16),
              ),
            );
          }

          final completed =
              state.tasks.where((t) => t.isCompleted).length;

          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: const EdgeInsets.all(16),
                child: Text(
                  'Выполнено: $completed из ${state.tasks.length}',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ),
              Expanded(
                child: ListView.builder(
                  itemCount: state.tasks.length,
                  itemBuilder: (context, index) {
                    final task = state.tasks[index];
                    final bloc = context.read<TaskBloc>();
                    return TaskListItem(
                      task: task,
                      onToggle: () =>
                          bloc.add(ToggleTaskEvent(task.id)),
                      onDelete: () =>
                          bloc.add(DeleteTaskEvent(task.id)),
                    );
                  },
                ),
              ),
            ],
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAddDialog(context),
        child: const Icon(Icons.add),
      ),
    );
  }

  Future<void> _showAddDialog(BuildContext context) async {
    final title = await showDialog<String>(
      context: context,
      builder: (_) => const AddTaskDialog(),
    );
    if (title != null && context.mounted) {
      context.read<TaskBloc>().add(AddTaskEvent(title));
    }
  }
}
