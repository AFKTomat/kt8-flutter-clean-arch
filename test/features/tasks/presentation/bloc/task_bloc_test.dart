import 'package:bloc_test/bloc_test.dart';
import 'package:dartz/dartz.dart' hide Task;
import 'package:flutter_test/flutter_test.dart';
import 'package:kt8_app/core/error/failures.dart';
import 'package:kt8_app/core/usecases/usecase.dart' show NoParams;
import 'package:kt8_app/features/tasks/domain/entities/task.dart';
import 'package:kt8_app/features/tasks/domain/usecases/add_task.dart';
import 'package:kt8_app/features/tasks/domain/usecases/delete_task.dart';
import 'package:kt8_app/features/tasks/domain/usecases/get_tasks.dart';
import 'package:kt8_app/features/tasks/domain/usecases/toggle_task.dart';
import 'package:kt8_app/features/tasks/presentation/bloc/task_bloc.dart';
import 'package:mocktail/mocktail.dart';

class MockGetTasks extends Mock implements GetTasks {}

class MockAddTask extends Mock implements AddTask {}

class MockToggleTask extends Mock implements ToggleTask {}

class MockDeleteTask extends Mock implements DeleteTask {}

void main() {
  late TaskBloc bloc;
  late MockGetTasks mockGetTasks;
  late MockAddTask mockAddTask;
  late MockToggleTask mockToggleTask;
  late MockDeleteTask mockDeleteTask;

  const tTasks = [
    Task(id: '1', title: 'Test', isCompleted: false),
  ];

  setUp(() {
    mockGetTasks = MockGetTasks();
    mockAddTask = MockAddTask();
    mockToggleTask = MockToggleTask();
    mockDeleteTask = MockDeleteTask();
    bloc = TaskBloc(
      getTasks: mockGetTasks,
      addTask: mockAddTask,
      toggleTask: mockToggleTask,
      deleteTask: mockDeleteTask,
    );
  });

  blocTest<TaskBloc, TaskState>(
    'emits [loading, success] when LoadTasksEvent succeeds',
    build: () {
      when(() => mockGetTasks(const NoParams()))
          .thenAnswer((_) async => const Right(tTasks));
      return bloc;
    },
    act: (bloc) => bloc.add(const LoadTasksEvent()),
    expect: () => [
      const TaskState(status: TaskStatus.loading),
      const TaskState(status: TaskStatus.success, tasks: tTasks),
    ],
  );

  blocTest<TaskBloc, TaskState>(
    'emits [loading, failure] when LoadTasksEvent fails',
    build: () {
      when(() => mockGetTasks(const NoParams()))
          .thenAnswer((_) async => const Left(CacheFailure()));
      return bloc;
    },
    act: (bloc) => bloc.add(const LoadTasksEvent()),
    expect: () => [
      const TaskState(status: TaskStatus.loading),
      const TaskState(
        status: TaskStatus.failure,
        errorMessage: 'Ошибка локального хранилища',
      ),
    ],
  );
}
