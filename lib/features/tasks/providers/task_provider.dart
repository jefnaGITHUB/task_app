import 'package:flutter/material.dart';
import '../domain/task.dart';
import '../data/task_service.dart';

class TaskProvider extends ChangeNotifier {
  final TaskService _taskService = TaskService();
  List<Task> _tasks = [];

  List<Task> get tasks => _tasks;

  TaskProvider() {
    loadTasks();  // Load at startup
  }

  Future<void> loadTasks() async {
    _tasks = await _taskService.loadTasks();
    notifyListeners();
  }

  Future<void> _saveTasks() async {
    await _taskService.saveTasks(_tasks);
  }

  void addTask(String title, String? description) {
    _tasks.add(Task(title: title, description: description));
    _saveTasks();
    notifyListeners();
  }

  void toggleTask(int index) {
    _tasks[index].isDone = !_tasks[index].isDone;
    _saveTasks();
    notifyListeners();
  }

  void deleteTask(int index) {
    _tasks.removeAt(index);
    _saveTasks();
    notifyListeners();
  }
}
