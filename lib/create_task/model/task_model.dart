import 'package:hive/hive.dart';

part 'task_model.g.dart';

@HiveType(typeId: 1)
class TaskModel extends HiveObject {
  @HiveField(0)
  int? id;
  @HiveField(1)
  String name;
  @HiveField(2)
  List<String> status;
  @HiveField(3)
  DateTime startDate;
  @HiveField(4)
  DateTime endDate;
  @HiveField(5)
  String priority;
  @HiveField(6)
  String currentStatus;
  @HiveField(7)
  String description;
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
