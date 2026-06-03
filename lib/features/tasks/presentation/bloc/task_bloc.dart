import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/usecases/usecase.dart';
import '../../domain/entities/task.dart';
import '../../domain/usecases/add_task.dart';
import '../../domain/usecases/delete_task.dart';
import '../../domain/usecases/get_tasks.dart';
import '../../domain/usecases/toggle_task.dart';

part 'task_event.dart';
part 'task_state.dart';

class TaskBloc extends Bloc<TaskEvent, TaskState> {
  TaskBloc({
    required this.getTasks,
    required this.addTask,
    required this.toggleTask,
    required this.deleteTask,
  }) : super(const TaskState()) {
    on<LoadTasksEvent>(_onLoadTasks);
    on<AddTaskEvent>(_onAddTask);
    on<ToggleTaskEvent>(_onToggleTask);
    on<DeleteTaskEvent>(_onDeleteTask);
  }

  final GetTasks getTasks;
  final AddTask addTask;
  final ToggleTask toggleTask;
  final DeleteTask deleteTask;

  Future<void> _onLoadTasks(
    LoadTasksEvent event,
    Emitter<TaskState> emit,
  ) async {
    emit(state.copyWith(status: TaskStatus.loading, errorMessage: ''));
    final result = await getTasks(const NoParams());
    result.fold(
      (failure) => emit(
        state.copyWith(
          status: TaskStatus.failure,
          errorMessage: failure.message,
        ),
      ),
      (tasks) => emit(
        state.copyWith(status: TaskStatus.success, tasks: tasks),
      ),
    );
  }

  Future<void> _onAddTask(
    AddTaskEvent event,
    Emitter<TaskState> emit,
  ) async {
    if (event.title.trim().isEmpty) return;

    final result = await addTask(AddTaskParams(title: event.title));
    result.fold(
      (failure) => emit(state.copyWith(errorMessage: failure.message)),
      (task) => emit(
        state.copyWith(
          status: TaskStatus.success,
          tasks: [...state.tasks, task],
          errorMessage: '',
        ),
      ),
    );
  }

  Future<void> _onToggleTask(
    ToggleTaskEvent event,
    Emitter<TaskState> emit,
  ) async {
    final result = await toggleTask(ToggleTaskParams(id: event.id));
    result.fold(
      (failure) => emit(state.copyWith(errorMessage: failure.message)),
      (updated) {
        final tasks = state.tasks
            .map((task) => task.id == updated.id ? updated : task)
            .toList();
        emit(state.copyWith(tasks: tasks, errorMessage: ''));
      },
    );
  }

  Future<void> _onDeleteTask(
    DeleteTaskEvent event,
    Emitter<TaskState> emit,
  ) async {
    final result = await deleteTask(DeleteTaskParams(id: event.id));
    result.fold(
      (failure) => emit(state.copyWith(errorMessage: failure.message)),
      (_) {
        final tasks =
            state.tasks.where((task) => task.id != event.id).toList();
        emit(state.copyWith(tasks: tasks, errorMessage: ''));
      },
    );
  }
}
