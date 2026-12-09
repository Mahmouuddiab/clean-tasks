import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/datasources/task_local_data_source.dart';
import '../../data/repositories/task_repository_impl.dart';
import '../../domain/entities/task.dart';
import '../../domain/repositories/task_repository.dart';
import '../../domain/usecases/add_task.dart';
import '../../domain/usecases/get_tasks.dart';
import '../../domain/usecases/toggle_task.dart';

final taskDataSourceProvider = Provider<TaskLocalDataSource>(
  (ref) => InMemoryTaskLocalDataSource(),
);

final taskRepositoryProvider = Provider<TaskRepository>(
  (ref) => TaskRepositoryImpl(ref.watch(taskDataSourceProvider)),
);

final getTasksProvider = Provider<GetTasks>(
  (ref) => GetTasks(ref.watch(taskRepositoryProvider)),
);

final addTaskProvider = Provider<AddTask>(
  (ref) => AddTask(ref.watch(taskRepositoryProvider)),
);

final toggleTaskProvider = Provider<ToggleTask>(
  (ref) => ToggleTask(ref.watch(taskRepositoryProvider)),
);

final taskControllerProvider =
    NotifierProvider<TaskController, List<Task>>(TaskController.new);

class TaskController extends Notifier<List<Task>> {
  @override
  List<Task> build() => ref.read(getTasksProvider).call();

  Future<void> add(String title) async {
    await ref.read(addTaskProvider).call(title);
    state = ref.read(getTasksProvider).call();
  }

  Future<void> toggle(String id) async {
    await ref.read(toggleTaskProvider).call(id);
    state = ref.read(getTasksProvider).call();
  }
}
