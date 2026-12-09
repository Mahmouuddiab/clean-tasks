import '../../domain/entities/task.dart';
import '../../domain/repositories/task_repository.dart';
import '../datasources/task_local_data_source.dart';

class TaskRepositoryImpl implements TaskRepository {
  TaskRepositoryImpl(this.dataSource);

  final TaskLocalDataSource dataSource;
  int _nextId = 4;

  @override
  List<Task> getTasks() => dataSource.readTasks();

  @override
  Future<void> addTask(String title) async {
    final tasks = dataSource.readTasks().toList();
    tasks.insert(
      0,
      Task(id: '${_nextId++}', title: title, isCompleted: false),
    );
    dataSource.writeTasks(tasks);
  }

  @override
  Future<void> toggleTask(String id) async {
    final tasks = dataSource.readTasks().map((task) {
      return task.id == id
          ? task.copyWith(isCompleted: !task.isCompleted)
          : task;
    }).toList();
    dataSource.writeTasks(tasks);
  }
}
