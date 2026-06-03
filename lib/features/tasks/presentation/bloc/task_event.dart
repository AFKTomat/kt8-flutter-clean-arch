part of 'task_bloc.dart';

abstract class TaskEvent extends Equatable {
  const TaskEvent();

  @override
  List<Object?> get props => [];
}

class LoadTasksEvent extends TaskEvent {
  const LoadTasksEvent();
}

class AddTaskEvent extends TaskEvent {
  const AddTaskEvent(this.title);

  final String title;

  @override
  List<Object?> get props => [title];
}

class ToggleTaskEvent extends TaskEvent {
  const ToggleTaskEvent(this.id);

  final String id;

  @override
  List<Object?> get props => [id];
}

class DeleteTaskEvent extends TaskEvent {
  const DeleteTaskEvent(this.id);

  final String id;

  @override
  List<Object?> get props => [id];
}
