import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:intl/intl.dart';
import 'package:task_manager/constants/colors.dart';
import 'package:task_manager/constants/common_widget.dart';
import 'package:task_manager/constants/extensions.dart';
import 'package:task_manager/constants/hive_variables.dart';
import 'package:task_manager/create_task/model/task_model.dart';

class CreateTaskNotifier extends ChangeNotifier {
  void clearVariables() {
    priorityStatus = '';
    taskNameController = TextEditingController();
    taskStartDateController = TextEditingController();
    taskEndDateController = TextEditingController();
    taskStatusController = TextEditingController();
    status = [];
    selectedStartDate = null;
    selectedEndDate = null;
  }

  String priorityStatus = '';

  void setPriorityStatus(String status) {
    priorityStatus = status;
    notifyListeners();
  }

  TextEditingController taskNameController = TextEditingController();
  TextEditingController taskStartDateController = TextEditingController();
  TextEditingController taskEndDateController = TextEditingController();
  TextEditingController taskDescriptionController = TextEditingController();

  TextEditingController taskStatusController = TextEditingController();
  List<String> status = [];
  void handleInputChange(String value) {
    if (value.endsWith(',') || value.endsWith(' ')) {
      String newTag = value.replaceAll(',', '').trim();

      if (newTag.isNotEmpty) {
        status.add(newTag.capitalizeFirstLetter());
        taskStatusController.clear();
        notifyListeners();
      }
    }
  }

  void removeStatus(String value) {
    status.remove(value);

    notifyListeners();
  }

  DateTime? selectedStartDate;
  DateTime? selectedEndDate;

  Future<void> selectStartDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedStartDate ?? DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2025, 12, 31), // Set to a fixed future date or calculation
    );

    if (picked != null) {
      selectedStartDate = picked;
      taskStartDateController.text = convertDate(selectedStartDate.toString());

      // VALIDATION: If the new start date is after the existing end date, reset end date
      if (selectedEndDate != null && selectedStartDate!.isAfter(selectedEndDate!)) {
        selectedEndDate = null;
        taskEndDateController.clear();
      }

      notifyListeners();
    }
  }

  Future<void> selectEndDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      // Start the calendar at the Start Date if it exists, otherwise today
      initialDate: selectedEndDate ?? selectedStartDate ?? DateTime.now(),
      // VALIDATION: firstDate is now restricted to selectedStartDate
      firstDate: selectedStartDate ?? DateTime.now(),
      lastDate: DateTime(2025, 12, 31),
    );

    if (picked != null) {
      selectedEndDate = picked;
      taskEndDateController.text = convertDate(selectedEndDate.toString());
      notifyListeners();
    }
  }

  String convertDate(String date) {
    DateTime dataDate = DateTime.parse(date);

    String formatted = DateFormat("dd / MMM / yyyy").format(dataDate).toUpperCase();
    return formatted;
  }
  /* HIVE FUNCTIONALITIES */

  List<TaskModel> _tasks = [];

  List<TaskModel> get tasks => _tasks;

  // CREATE
  Future<void> addTask() async {
    var box = Hive.box<TaskModel>(HiveBox.userHiveBox);
    final newTask = TaskModel(
      description: taskDescriptionController.text,
      name: taskNameController.text,
      startDate: DateTime.now(),
      endDate: DateTime.now(),
      status: status,
      priority: priorityStatus,
      currentStatus: 'Pending',
    );
    await box.add(newTask);
    notifyListeners();
  }

  // DELETE
  Future<void> deleteTask(int index) async {
    var box = Hive.box<TaskModel>(HiveBox.userHiveBox);
    await box.deleteAt(index);
    _tasks = box.values.toList();
    notifyListeners();
  }

  String? validateTask() {
    if (taskNameController.text.trim().isEmpty) {
      return "Task name is required";
    }

    if (selectedStartDate == null) {
      return "Start date is required";
    }

    if (selectedEndDate == null) {
      return "End date is required";
    }

    if (selectedStartDate!.isAfter(selectedEndDate!)) {
      return "End date cannot be before start date";
    }

    if (status.isEmpty) {
      return "Please add at least one tag/status";
    }
    if (priorityStatus.isEmpty) {
      return "Please select a priority status";
    }

    return null;
  }

  void onCreatePressed(BuildContext context) {
    final String? error = validateTask();

    if (error != null) {
      toast(context, title: error, backgroundColor: AppColor.red);
    } else {
      addTask();
    }
  }
}
