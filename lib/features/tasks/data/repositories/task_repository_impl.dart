import 'package:dartz/dartz.dart' hide Task;
import 'package:uuid/uuid.dart';

import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/task.dart';
import '../../domain/repositories/task_repository.dart';
import '../datasources/task_local_data_source.dart';
import '../models/task_model.dart';

class TaskRepositoryImpl implements TaskRepository {
  TaskRepositoryImpl({required this.localDataSource});

  final TaskLocalDataSource localDataSource;
  final _uuid = const Uuid();

  @override
  Future<Either<Failure, List<Task>>> getTasks() async {
    try {
      final tasks = await localDataSource.getCachedTasks();
      return Right(tasks);
    } on CacheException {
      return const Left(CacheFailure());
    }
  }

  @override
  Future<Either<Failure, Task>> addTask(String title) async {
    try {
      final tasks = await localDataSource.getCachedTasks();
      final newTask = TaskModel(
        id: _uuid.v4(),
        title: title.trim(),
        isCompleted: false,
      );
      await localDataSource.cacheTasks([...tasks, newTask]);
      return Right(newTask);
    } on CacheException {
      return const Left(CacheFailure());
    }
  }

  @override
  Future<Either<Failure, Task>> toggleTask(String id) async {
    try {
      final tasks = await localDataSource.getCachedTasks();
      final index = tasks.indexWhere((task) => task.id == id);
      if (index == -1) {
        return const Left(CacheFailure('Задача не найдена'));
      }
      final updated = TaskModel(
        id: tasks[index].id,
        title: tasks[index].title,
        isCompleted: !tasks[index].isCompleted,
      );
      final updatedList = List<TaskModel>.from(tasks)..[index] = updated;
      await localDataSource.cacheTasks(updatedList);
      return Right(updated);
    } on CacheException {
      return const Left(CacheFailure());
    }
  }

  @override
  Future<Either<Failure, void>> deleteTask(String id) async {
    try {
      final tasks = await localDataSource.getCachedTasks();
      final updatedList = tasks.where((task) => task.id != id).toList();
      await localDataSource.cacheTasks(updatedList);
      return const Right(null);
    } on CacheException {
      return const Left(CacheFailure());
    }
  }
}
