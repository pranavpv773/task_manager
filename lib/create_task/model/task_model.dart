import 'package:hive/hive.dart';

part 'task_model.g.dart';

@HiveType(typeId: 1)
class TaskModel extends HiveObject {
  @HiveField(0)
  int? id;
  @HiveField(1)
  final String name;
  @HiveField(2)
  final List<String> status;
  @HiveField(3)
  final DateTime startDate;
  @HiveField(4)
  final DateTime endDate;
  @HiveField(5)
  final String priority;
  @HiveField(6)
  final String currentStatus;
  @HiveField(7)
  final String description;
  TaskModel({
    required this.name,
    this.id,
    required this.description,
    required this.status,
    required this.startDate,
    required this.endDate,
    required this.priority,
    required this.currentStatus,
    r,
  });
}
