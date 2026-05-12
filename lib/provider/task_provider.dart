import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:task_manager_application/model/task.dart';
import 'package:task_manager_application/service/task_service.dart';

class TaskProvider extends ChangeNotifier {
  final TaskService _taskService = TaskService();
  List<Task> _tasks = [];
  bool _isLoading = false;
  String _error = "";

  List<Task> get tasks => _tasks;
  bool get isLoading => _isLoading;
  String get error => _error;

  Future<bool> fetchAllTasks(
    int page,
    int size,
    String sortBy,
    String sortDirection,
    String token,
  ) async {
    _isLoading = true;
    _error = '';
    notifyListeners();

    try {
      final response = await _taskService.fetchAllTasks(
        page,
        size,
        sortBy,
        sortDirection,
        token,
      );
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final tasksJson = data['data']['content'] as List;

        _tasks = tasksJson.map((e) => Task.fromJson(e)).toList();

        _setLoading(false);
        return true;
      } else if (response.statusCode == 401) {
        _error = 'Unauthorized. Please login again.';
      } else {
        _error = 'Server error: ${response.statusCode}';
      }
    } catch (e) {
      _error = 'Cannot reach server. Check your connection.';
    }
    _setLoading(false);
    return false;
  }

  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }
}
