import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../../../core/models/task_model.dart';
import '../../domain/repositories/task_repository.dart';

// Events
abstract class TaskEvent extends Equatable {
  const TaskEvent();
  @override
  List<Object?> get props => [];
}

class LoadTasks extends TaskEvent {}

class UpdateTasksLocally extends TaskEvent {
  final List<Task> tasks;
  const UpdateTasksLocally(this.tasks);
  @override
  List<Object?> get props => [tasks];
}

class ToggleTaskCompletion extends TaskEvent {
  final Task task;
  const ToggleTaskCompletion(this.task);
  @override
  List<Object?> get props => [task];
}

class DeleteTaskRequested extends TaskEvent {
  final String taskId;
  const DeleteTaskRequested(this.taskId);
  @override
  List<Object?> get props => [taskId];
}

class AddTaskRequested extends TaskEvent {
  final Task task;
  const AddTaskRequested(this.task);
  @override
  List<Object?> get props => [task];
}

// States
abstract class TaskState extends Equatable {
  const TaskState();
  @override
  List<Object?> get props => [];
}

class TaskInitial extends TaskState {}
class TaskLoading extends TaskState {}
class TaskLoaded extends TaskState {
  final List<Task> tasks;
  const TaskLoaded(this.tasks);
  @override
  List<Object?> get props => [tasks];
  
  double get completionPercentage {
    if (tasks.isEmpty) return 0.0;
    final today = DateTime.now();
    final todaysTasks = tasks.where((t) => 
      t.dueDate.year == today.year && 
      t.dueDate.month == today.month && 
      t.dueDate.day == today.day
    ).toList();
    
    if (todaysTasks.isEmpty) return 0.0;
    final completedCount = todaysTasks.where((t) => t.isCompleted).length;
    return (completedCount / todaysTasks.length).clamp(0.0, 1.0);
  }
}
class TaskError extends TaskState {
  final String message;
  const TaskError(this.message);
  @override
  List<Object?> get props => [message];
}

// BLoC
class TaskBloc extends Bloc<TaskEvent, TaskState> {
  final TaskRepository _repository;

  TaskBloc({required TaskRepository repository})
      : _repository = repository,
        super(TaskInitial()) {
    on<LoadTasks>(_onLoadTasks);
    on<UpdateTasksLocally>(_onUpdateTasksLocally);
    on<ToggleTaskCompletion>(_onToggleTaskCompletion);
    on<DeleteTaskRequested>(_onDeleteTaskRequested);
    on<AddTaskRequested>(_onAddTaskRequested);

    // Listen to repository stream
    _repository.watchTasks().listen((tasks) {
      add(UpdateTasksLocally(tasks));
    });
  }

  Future<void> _onLoadTasks(LoadTasks event, Emitter<TaskState> emit) async {
    emit(TaskLoading());
    try {
      final tasks = await _repository.getTasks();
      emit(TaskLoaded(tasks));
    } catch (e) {
      emit(TaskError(e.toString()));
    }
  }

  void _onUpdateTasksLocally(UpdateTasksLocally event, Emitter<TaskState> emit) {
    emit(TaskLoaded(event.tasks));
  }

  Future<void> _onToggleTaskCompletion(
      ToggleTaskCompletion event, Emitter<TaskState> emit) async {
    try {
      final updatedTask = event.task.copyWith(isCompleted: !event.task.isCompleted);
      await _repository.updateTask(updatedTask);
    } catch (e) {
      emit(TaskError('Failed to update task: $e'));
    }
  }

  Future<void> _onDeleteTaskRequested(
      DeleteTaskRequested event, Emitter<TaskState> emit) async {
    try {
      await _repository.deleteTask(event.taskId);
    } catch (e) {
      emit(TaskError('Failed to delete task: $e'));
    }
  }

  Future<void> _onAddTaskRequested(
      AddTaskRequested event, Emitter<TaskState> emit) async {
    try {
      await _repository.addTask(event.task);
    } catch (e) {
      emit(TaskError('Failed to add task: $e'));
    }
  }
}
