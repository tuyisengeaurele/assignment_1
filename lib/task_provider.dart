import 'package:flutter/foundation.dart';
import 'task_model.dart';

class TaskProvider extends ChangeNotifier {
  final List<Task> _tasks = [];

  List<Task> get tasks => List.unmodifiable(_tasks);

  void addTask(String title) {
    final clean = title.trim();
    if (clean.isEmpty) return;
    _tasks.add(Task(title: clean));
    notifyListeners();
  }

  void toggleTask(int index) {
    if (index < 0 || index >= _tasks.length) return;
    _tasks[index].isDone = !_tasks[index].isDone;
    notifyListeners();
  }

  void removeTask(int index) {
    if (index < 0 || index >= _tasks.length) return;
    _tasks.removeAt(index);
    notifyListeners();
  }

  void clearAll() {
    _tasks.clear();
    notifyListeners();
  }
}
