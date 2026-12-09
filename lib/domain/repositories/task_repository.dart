import '../entities/task.dart';

abstract interface class TaskRepository {
  List<Task> getTasks();
  Future<void> addTask(String title);
  Future<void> toggleTask(String id);
}
