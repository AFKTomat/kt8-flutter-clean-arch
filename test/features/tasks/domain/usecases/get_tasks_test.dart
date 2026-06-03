import 'package:dartz/dartz.dart' hide Task;
import 'package:flutter_test/flutter_test.dart';
import 'package:kt8_app/core/error/failures.dart';
import 'package:kt8_app/core/usecases/usecase.dart';
import 'package:kt8_app/features/tasks/domain/entities/task.dart';
import 'package:kt8_app/features/tasks/domain/repositories/task_repository.dart';
import 'package:kt8_app/features/tasks/domain/usecases/get_tasks.dart';
import 'package:mocktail/mocktail.dart';

class MockTaskRepository extends Mock implements TaskRepository {}

void main() {
  late GetTasks usecase;
  late MockTaskRepository mockRepository;

  const tTasks = [
    Task(id: '1', title: 'Test', isCompleted: false),
  ];

  setUp(() {
    mockRepository = MockTaskRepository();
    usecase = GetTasks(mockRepository);
  });

  test('should get tasks from repository', () async {
    when(() => mockRepository.getTasks())
        .thenAnswer((_) async => const Right(tTasks));

    final result = await usecase(const NoParams());

    expect(result, const Right(tTasks));
    verify(() => mockRepository.getTasks()).called(1);
    verifyNoMoreInteractions(mockRepository);
  });

  test('should return failure when repository fails', () async {
    when(() => mockRepository.getTasks())
        .thenAnswer((_) async => const Left(CacheFailure()));

    final result = await usecase(const NoParams());

    expect(result, const Left(CacheFailure()));
  });
}
