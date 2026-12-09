import '../repositories/task_repository.dart';

class AddTask {
  const AddTask(this.repository);
  final TaskRepository repository;

  Future<void> call(String title) {
    final value = title.trim();
    if (value.isEmpty) {
      throw ArgumentError('Task title cannot be empty.');
    }
    return repository.addTask(value);
  }
}
