import 'package:dartz/dartz.dart' hide Task;
import 'package:equatable/equatable.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/task.dart';
import '../repositories/task_repository.dart';

class AddTask implements UseCase<Task, AddTaskParams> {
  AddTask(this.repository);

  final TaskRepository repository;

  @override
  Future<Either<Failure, Task>> call(AddTaskParams params) {
    return repository.addTask(params.title);
  }
}

class AddTaskParams extends Equatable {
  const AddTaskParams({required this.title});

  final String title;

  @override
  List<Object?> get props => [title];
}
