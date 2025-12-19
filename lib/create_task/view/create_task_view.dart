import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:task_manager/constants/colors.dart';
import 'package:task_manager/constants/common_widget.dart';
import 'package:task_manager/constants/extensions.dart';
import 'package:task_manager/constants/sized_box.dart';
import 'package:task_manager/constants/theme/view_model/theme_notifier.dart';
import 'package:task_manager/create_task/view/widget/priority_w_idget.dart';
import 'package:task_manager/create_task/view_model/create_task_notifier.dart';

class CreateTaskView extends StatefulWidget {
  const CreateTaskView({super.key});

  @override
  State<CreateTaskView> createState() => _CreateTaskViewState();
}

class _CreateTaskViewState extends State<CreateTaskView> {
  var sizeBoxH = SizeBoxH(20);
  var sizeBoxH2 = SizeBoxH(10);

  @override
  Widget build(BuildContext context) {
    final themeNotifier = Provider.of<ThemeNotifier>(context);
    bool isDarkMode = themeNotifier.themeMode == ThemeMode.dark;
    return Scaffold(
      resizeToAvoidBottomInset: false,
      appBar: AppBar(
        title: Consumer<CreateTaskNotifier>(
          builder: (context, notifier, child) {
            return text(text: '${notifier.isFromEdit ? 'Edit' : 'New'} Task', size: 18, fontWeight: FontWeight.w600);
          },
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Consumer<CreateTaskNotifier>(
            builder: (context, notifier, child) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  text(text: 'Name', size: 14, fontWeight: FontWeight.w600),
                  sizeBoxH2,
                  buildCommonTextFormField(
                    onChanged: (val) {},
                    bgColor: Colors.transparent,
                    hintText: "Name of the task",
                    keyboardType: TextInputType.name,
                    textInputAction: TextInputAction.next,
                    controller: notifier.taskNameController,
                    context: context,
                    radius: 10,
                  ),
                  sizeBoxH,
                  text(text: 'Description', size: 14, fontWeight: FontWeight.w600),
                  sizeBoxH2,
                  buildCommonTextFormField(
                    onChanged: (val) {},
                    bgColor: Colors.transparent,
                    hintText: "Description of the task",
                    keyboardType: TextInputType.multiline,
                    textInputAction: TextInputAction.next,
                    controller: notifier.taskDescriptionController,
                    maxLine: 4,
                    context: context,
                    radius: 10,
                  ),
                  sizeBoxH,
                  text(text: 'Start Date', size: 14, fontWeight: FontWeight.w600),
                  sizeBoxH2,
                  buildCommonTextFormField(
                    onTap: () {
                      notifier.selectStartDate(context);
                    },
                    onChanged: (val) {},
                    readOnly: true,
                    bgColor: Colors.transparent,
                    hintText: "Starting Date",
                    keyboardType: TextInputType.datetime,
                    textInputAction: TextInputAction.next,
                    controller: notifier.taskStartDateController,
                    context: context,
                    radius: 10,
                  ),
                  sizeBoxH,
                  text(text: 'End Date', size: 14, fontWeight: FontWeight.w600),
                  sizeBoxH2,
                  buildCommonTextFormField(
                    onTap: () {
                      notifier.selectEndDate(context);
                    },
                    onChanged: (val) {},
                    readOnly: true,
                    bgColor: Colors.transparent,
                    hintText: "End Date",
                    keyboardType: TextInputType.datetime,
                    textInputAction: TextInputAction.next,
                    controller: notifier.taskEndDateController,
                    context: context,
                    radius: 10,
                  ),
                  sizeBoxH,
                  text(text: 'Status', size: 14, fontWeight: FontWeight.w600),
                  sizeBoxH2,
                  buildCommonTextFormField(
                    onChanged: (val) {
                      notifier.handleInputChange(val);
                    },
                    bgColor: Colors.transparent,
                    hintText: "Add status by entering comma(,)",
                    keyboardType: TextInputType.name,
                    textInputAction: TextInputAction.next,
                    controller: notifier.taskStatusController,
                    context: context,
                    radius: 10,
                  ),
                  sizeBoxH,
                  Wrap(
                    spacing: 10, // horizontal spacing
                    runSpacing: 4, // vertical spacing
                    children: notifier.status.map((status) {
                      return GestureDetector(
                        onTap: () {
                          notifier.removeStatus(status);
                        },
                        child: Container(
                          padding: EdgeInsets.symmetric(vertical: 10, horizontal: 16),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            color: isDarkMode ? AppColor.primary : AppColor.primary.withOpacity(.1),
                            border: Border.all(color: AppColor.black.withOpacity(.2)),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              text(
                                text: status,
                                color: isDarkMode ? AppColor.white : AppColor.black,
                                size: 16,
                                fontWeight: FontWeight.w400,
                              ),
                            ],
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                  sizeBoxH,
                  text(text: 'Priority', size: 14, fontWeight: FontWeight.w600),
                  sizeBoxH2,
                  PriorityWIdget(priority: 'High'),
                  sizeBoxH2,
                  PriorityWIdget(priority: 'Medium'),
                  sizeBoxH2,
                  PriorityWIdget(priority: 'Low'),
                  SizeBoxH(100),
                ],
              );
            },
          ),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: Padding(
        padding: const EdgeInsets.all(16),
        child: Consumer<CreateTaskNotifier>(
          builder: (context, notifier, child) {
            return button(
              width: Responsive.width * 100,
              isLoading: false,
              height: 50,
              onTap: () {
                context.read<CreateTaskNotifier>().onCreatePressed(context);
              },
              borderRadius: BorderRadius.circular(10),
              name: notifier.isFromEdit ? "Update" : 'Create',
              fontSize: 18,
              fontWeight: FontWeight.bold,
            );
          },
        ),
      ),
    );
  }
}
