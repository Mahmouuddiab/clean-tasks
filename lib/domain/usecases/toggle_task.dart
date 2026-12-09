import '../repositories/task_repository.dart';

class ToggleTask {
  const ToggleTask(this.repository);
  final TaskRepository repository;

  Future<void> call(String id) => repository.toggleTask(id);
}
