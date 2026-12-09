import '../../domain/entities/task.dart';

abstract interface class TaskLocalDataSource {
  List<Task> readTasks();
  void writeTasks(List<Task> tasks);
}

class InMemoryTaskLocalDataSource implements TaskLocalDataSource {
  final List<Task> _tasks = [
    const Task(
        id: '1', title: 'Review project requirements', isCompleted: true),
    const Task(id: '2', title: 'Build the home screen', isCompleted: false),
    const Task(id: '3', title: 'Connect the repository', isCompleted: false),
  ];

  @override
  List<Task> readTasks() => List.unmodifiable(_tasks);

  @override
  void writeTasks(List<Task> tasks) {
    _tasks
      ..clear()
      ..addAll(tasks);
  }
}
