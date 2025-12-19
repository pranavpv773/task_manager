// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:task_manager/constants/colors.dart';
import 'package:task_manager/constants/common_widget.dart';
import 'package:task_manager/constants/hive_variables.dart';
import 'package:task_manager/create_task/model/task_model.dart';

class HomeNotifier extends ChangeNotifier {
  String getGreeting() {
    final hour = DateTime.now().hour;

    if (hour < 12) {
      return 'Good Morning ☀️';
    } else if (hour < 17) {
      return 'Good Afternoon 🌤️';
    } else if (hour < 21) {
      return 'Good Evening 🌙';
    } else {
      return 'Good Night 😴';
    }
  }

  String taskStatus = 'Ongoing Task';
  String updateStatus = 'Pending';

  void setUpdateStatus(String status) {
    updateStatus = status;
    print(updateStatus);
    notifyListeners();
  }

  void setTaskStatus(String status) {
    taskStatus = status;
    notifyListeners();
  }

  int getDaysFromToday(DateTime apiEndDate) {
    DateTime end = apiEndDate;
    DateTime now = DateTime.now();

    // Normalize both to midnight
    DateTime today = DateTime(now.year, now.month, now.day);
    DateTime endDate = DateTime(end.year, end.month, end.day);
    return endDate.difference(today).inDays;
  }

  /* Search */

  List<TaskModel> searchTasks = [];
  TextEditingController searchQuery = TextEditingController(); // Track the search text

  void clearSearch() {
    searchQuery.clear();
    searchTasks.clear();
  }

  void searchFunction() {
    if (searchQuery.text.length >= 3) {
      searchTasks = tasks.where((task) => task.name.toLowerCase().contains(searchQuery.text.toLowerCase())).toList();
    }
    print(searchTasks);
    notifyListeners();
  }

  // Update query and rebuild UI

  /* HIVE FUNCTIONALITIES */
  List<TaskModel> _tasks = [];

  List<TaskModel> get tasks => _tasks;

  // Initialize and load tasks
  Future<void> loadTasks({bool? isFromCreate}) async {
    var box = Hive.box<TaskModel>(HiveBox.userHiveBox);
    _tasks = box.values.toList();
    ongoingTasks = _tasks.where((task) => task.currentStatus.toLowerCase() == 'ongoing'.toLowerCase()).toList();
    pendingTasks = _tasks.where((task) => task.currentStatus.toLowerCase() == 'Pending'.toLowerCase()).toList();
    completedTasks = _tasks.where((task) => task.currentStatus.toLowerCase() == 'completed'.toLowerCase()).toList();
    if (isFromCreate == true) {
      notifyListeners();
    }
  }

  List<TaskModel> ongoingTasks = [];
  List<TaskModel> pendingTasks = [];
  List<TaskModel> completedTasks = [];

  // DELETE
  Future<void> deleteTask(int index, BuildContext context) async {
    try {
      var box = Hive.box<TaskModel>(HiveBox.userHiveBox);
      await box.deleteAt(index);
      _tasks = box.values.toList();
      toast(context, title: 'Task Deleted Successfully!', backgroundColor: AppColor.green);
      notifyListeners();
    } catch (e) {
      toast(context, title: 'Something went wrong! Please try After sometime!', backgroundColor: AppColor.red);
    }
  }

  // Update
  // UPDATE (Title or other details)
  Future<void> updateStatusTask(int index, BuildContext context) async {
    tasks[index].currentStatus = updateStatus;
    await tasks[index].save();
    loadTasks(isFromCreate: true);
    toast(context, title: 'Status Changed Successfully!', backgroundColor: AppColor.green);

    context.pop();
  }
}
