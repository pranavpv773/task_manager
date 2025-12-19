import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:task_manager/constants/hive_variables.dart';
import 'package:task_manager/create_task/model/task_model.dart';

class HomeNotifier extends ChangeNotifier {
  String taskStatus = 'Ongoing Task';

  void setTaskStatus(String status) {
    taskStatus = status;
    notifyListeners();
  }

  /* HIVE FUNCTIONALITIES */
  List<TaskModel> _tasks = [];

  List<TaskModel> get tasks => _tasks;

  // Initialize and load tasks
  Future<void> loadTasks() async {
    var box = Hive.box<TaskModel>(HiveBox.userHiveBox);
    _tasks = box.values.toList();
  }
}
