import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:task_manager/constants/app_images.dart';
import 'package:task_manager/constants/colors.dart';
import 'package:task_manager/constants/common_widget.dart';
import 'package:task_manager/constants/router.dart';
import 'package:task_manager/constants/sized_box.dart';
import 'package:task_manager/create_task/model/task_model.dart';
import 'package:task_manager/create_task/view_model/create_task_notifier.dart';
import 'package:task_manager/home/view_model/home_notifier.dart';

class TaskCard extends StatelessWidget {
  const TaskCard({
    super.key,
    required this.isDarkMode,
    required this.task,
    required this.name,
    required this.index,
    required this.days,
    required this.currentStatus,
  });
  final TaskModel task;
  final String name;
  final String currentStatus;
  final int index;
  final int days;
  final bool isDarkMode;

  @override
  Widget build(BuildContext context) {
    return Slidable(
      key: ValueKey(index),
      endActionPane: ActionPane(
        motion: const ScrollMotion(),
        children: [
          SlidableAction(
            borderRadius: BorderRadius.circular(16),
            onPressed: (BuildContext context) {
              context.read<HomeNotifier>().deleteTask(index, context);
            },
            backgroundColor: const Color(0xFFFE4A49),
            foregroundColor: Colors.white,
            icon: Icons.delete,
            label: 'Delete',
          ),
        ],
      ),

      child: Consumer<HomeNotifier>(
        builder: (context, notifier, child) {
          return GestureDetector(
            onTap: () {
              context.read<CreateTaskNotifier>().setControllers(task);
              context.read<CreateTaskNotifier>().setIsFromEdit(true);

              context.pushNamed(AppRouter.createTask);
            },
            child: Container(
              decoration: BoxDecoration(
                color: !isDarkMode ? AppColor.white : AppColor.lightBlack,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: isDarkMode ? Color.fromARGB(37, 246, 246, 246) : Color.fromARGB(27, 0, 0, 0),
                    blurRadius: 5,
                    offset: Offset(0, 0.50),
                    spreadRadius: 3,
                  ),
                ],
              ),
              padding: EdgeInsets.all(18),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Container(
                        height: 50,
                        width: 50,
                        decoration: BoxDecoration(image: DecorationImage(image: AssetImage(AppImages.gradientBg))),
                        child: Icon(Icons.calendar_month, color: AppColor.white),
                      ),
                      SizeBoxV(10),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          text(
                            text: name,
                            color: isDarkMode ? AppColor.white : Color(0xff2E3A59),
                            size: 18,
                            fontWeight: FontWeight.w600,
                          ),
                          SizeBoxH(2),
                          text(text: '$days Days ago', color: Color(0xffBFC8E8), size: 12, fontWeight: FontWeight.w600),
                        ],
                      ),
                    ],
                  ),

                  IconButton(
                    onPressed: () {
                      notifier.setUpdateStatus(currentStatus);
                      showDialog(
                        context: context,
                        barrierDismissible: false,
                        builder: (BuildContext context) {
                          return AlertDialog(
                            backgroundColor: isDarkMode ? AppColor.black40 : AppColor.white,
                            title: Text('Change Status', style: GoogleFonts.asul(fontWeight: FontWeight.w600)),
                            content: Consumer<HomeNotifier>(
                              builder: (context, notifier, child) {
                                return Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    GestureDetector(
                                      onTap: () {
                                        notifier.setUpdateStatus("Pending");
                                      },
                                      child: Container(
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(16),
                                          border: Border.all(color: AppColor.red),
                                        ),
                                        padding: EdgeInsets.all(16),
                                        child: Row(
                                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                          children: [
                                            text(
                                              text: 'Pending',
                                              color: isDarkMode ? AppColor.white : Color(0xff2E3A59),
                                              size: 18,
                                              fontWeight: FontWeight.w600,
                                            ),
                                            notifier.updateStatus == 'Pending'
                                                ? Icon(Icons.check_circle_outline_outlined, color: Colors.red)
                                                : SizedBox.shrink(),
                                          ],
                                        ),
                                      ),
                                    ),
                                    SizeBoxH(10),
                                    GestureDetector(
                                      onTap: () {
                                        notifier.setUpdateStatus("Ongoing");
                                      },
                                      child: Container(
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(16),
                                          border: Border.all(color: Colors.orange),
                                        ),
                                        padding: EdgeInsets.all(16),
                                        child: Row(
                                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                          children: [
                                            text(
                                              text: 'Ongoing',
                                              color: isDarkMode ? AppColor.white : Color(0xff2E3A59),
                                              size: 18,
                                              fontWeight: FontWeight.w600,
                                            ),
                                            // 'Ongoing Task', 'Pending Task', 'Completed Task'
                                            notifier.updateStatus == 'Ongoing'
                                                ? Icon(Icons.check_circle_outline_outlined, color: Colors.orange)
                                                : SizedBox.shrink(),
                                          ],
                                        ),
                                      ),
                                    ),
                                    SizeBoxH(10),
                                    GestureDetector(
                                      onTap: () {
                                        notifier.setUpdateStatus("Completed");
                                      },
                                      child: Container(
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(16),
                                          border: Border.all(color: AppColor.green),
                                        ),
                                        padding: EdgeInsets.all(16),
                                        child: Row(
                                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                          children: [
                                            text(
                                              text: 'Completed',
                                              color: isDarkMode ? AppColor.white : Color(0xff2E3A59),
                                              size: 18,
                                              fontWeight: FontWeight.w600,
                                            ),
                                            notifier.updateStatus == 'Completed'
                                                ? Icon(Icons.check_circle_outline_outlined, color: AppColor.green)
                                                : SizedBox.shrink(),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ],
                                );
                              },
                            ),
                            actions: <Widget>[
                              TextButton(
                                child: Text('Update', style: GoogleFonts.asul()),
                                onPressed: () async {
                                  notifier.updateStatusTask(index, context);
                                },
                              ),
                              TextButton(
                                child: Text(
                                  'Cancel',
                                  style: GoogleFonts.asul(color: isDarkMode ? AppColor.white : Colors.grey),
                                ),
                                onPressed: () {
                                  Navigator.pop(context);
                                },
                              ),
                            ],
                          );
                        },
                      );
                    },
                    icon: BounceIn(
                      child: Icon(Icons.swap_horiz_rounded, color: !isDarkMode ? AppColor.black : AppColor.white),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
