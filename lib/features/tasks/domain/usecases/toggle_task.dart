import 'package:dartz/dartz.dart' hide Task;
import 'package:equatable/equatable.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/task.dart';
import '../repositories/task_repository.dart';

class ToggleTask implements UseCase<Task, ToggleTaskParams> {
  ToggleTask(this.repository);

  final TaskRepository repository;

  @override
  Future<Either<Failure, Task>> call(ToggleTaskParams params) {
    return repository.toggleTask(params.id);
  }
}

class ToggleTaskParams extends Equatable {
  const ToggleTaskParams({required this.id});

  final String id;

  @override
  List<Object?> get props => [id];
}
