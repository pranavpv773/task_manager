import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:task_manager/constants/colors.dart';
import 'package:task_manager/constants/common_widget.dart';
import 'package:task_manager/constants/extensions.dart';
import 'package:task_manager/constants/router.dart';
import 'package:task_manager/constants/sized_box.dart';
import 'package:task_manager/constants/theme/view_model/theme_notifier.dart';
import 'package:task_manager/create_task/view_model/create_task_notifier.dart';
import 'package:task_manager/home/view/widget/task_card.dart';
import 'package:task_manager/home/view_model/home_notifier.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  @override
  void initState() {
    context.read<HomeNotifier>().loadTasks();
    super.initState();
  }

  List<String> taskHeader = ['Ongoing Task', 'Pending Task', 'Completed Task'];
  @override
  Widget build(BuildContext context) {
    final themeNotifier = Provider.of<ThemeNotifier>(context);
    bool isDarkMode = themeNotifier.themeMode == ThemeMode.dark;
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 100,
        centerTitle: false,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            text(text: 'Hi', size: 24, fontWeight: FontWeight.w900),
            text(text: context.read<HomeNotifier>().getGreeting(), size: 24, fontWeight: FontWeight.w900),
          ],
        ),
        actions: [
          Consumer<ThemeNotifier>(
            builder: (context, theme, child) {
              bool isDarkMode = themeNotifier.themeMode == ThemeMode.dark;
              return IconButton(
                onPressed: () {
                  themeNotifier.toggleTheme(!isDarkMode);
                },
                icon: Icon(!isDarkMode ? Icons.dark_mode : Icons.light_mode, size: 24),
              );
            },
          ),
        ],
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endDocked,
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColor.primary,
        foregroundColor: Colors.white,
        onPressed: () {
          context.read<CreateTaskNotifier>().setIsFromEdit(false);
          context.read<CreateTaskNotifier>().clearVariables();
          context.pushNamed(AppRouter.createTask);
        },
        child: Icon(Icons.add_rounded),
      ),

      body: SingleChildScrollView(
        child: RefreshIndicator(
          onRefresh: () async {
            return context.read<HomeNotifier>().loadTasks();
          },
          child: Consumer<HomeNotifier>(
            builder: (context, notifier, child) {
              return Column(
                children: [
                  SizedBox(
                    height: 80,
                    child: ListView.separated(
                      shrinkWrap: true,
                      scrollDirection: Axis.horizontal,
                      itemBuilder: (context, index) => GestureDetector(
                        onTap: () {
                          notifier.setTaskStatus(taskHeader[index]);
                        },
                        child: Container(
                          margin: EdgeInsets.symmetric(vertical: 10),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(
                              color: taskHeader[index] == notifier.taskStatus
                                  ? AppColor.primary
                                  : !isDarkMode
                                  ? AppColor.white
                                  : AppColor.lightBlack,
                            ),
                            color: taskHeader[index] == notifier.taskStatus
                                ? AppColor.primary
                                : !isDarkMode
                                ? AppColor.white
                                : AppColor.lightBlack,
                            boxShadow: [
                              BoxShadow(
                                color: isDarkMode ? Color.fromARGB(37, 246, 246, 246) : Color.fromARGB(27, 0, 0, 0),
                                blurRadius: 5,
                                offset: Offset(0, 0.50),
                                spreadRadius: 3,
                              ),
                            ],
                          ),
                          padding: EdgeInsets.all(16),
                          child: Center(
                            child: text(
                              text: taskHeader[index],
                              color: taskHeader[index] == notifier.taskStatus
                                  ? AppColor.white
                                  : isDarkMode
                                  ? AppColor.white
                                  : AppColor.black,
                              size: 12,
                              fontWeight: FontWeight.w900,
                            ),
                          ),
                        ),
                      ),
                      separatorBuilder: (context, index) => SizeBoxV(12),
                      itemCount: taskHeader.length,
                    ),
                  ),
                  SizeBoxH(20),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0),
                    child: buildCommonTextFormField(
                      readOnly: true,
                      onTap: () {
                        notifier.clearSearch();
                        context.pushNamed(AppRouter.searchTask);
                      },

                      bgColor: Colors.transparent,
                      hintText: "Search Task",
                      keyboardType: TextInputType.name,
                      textInputAction: TextInputAction.next,
                      controller: TextEditingController(),
                      context: context,
                      radius: 10,
                    ),
                  ),
                  SizeBoxH(20),
                  notifier.taskStatus == 'Ongoing Task'
                      ? ListView.separated(
                          padding: EdgeInsets.only(bottom: 16, left: 16, right: 16),
                          shrinkWrap: true,
                          physics: NeverScrollableScrollPhysics(),
                          itemBuilder: (context, index) {
                            final item = notifier.ongoingTasks[index];
                            return ZoomIn(
                              child: TaskCard(
                                task: item,
                                currentStatus: item.currentStatus,
                                isDarkMode: isDarkMode,
                                name: item.name.capitalizeFirstLetter(),
                                index: index,
                                days: notifier.getDaysFromToday(item.endDate),
                              ),
                            );
                          },
                          separatorBuilder: (context, index) => SizeBoxH(16),
                          itemCount: notifier.ongoingTasks.length,
                        )
                      : notifier.taskStatus == 'Pending Task'
                      ? ListView.separated(
                          padding: EdgeInsets.only(bottom: 16, left: 16, right: 16),
                          shrinkWrap: true,
                          physics: NeverScrollableScrollPhysics(),
                          itemBuilder: (context, index) {
                            final item = notifier.pendingTasks[index];
                            return ZoomIn(
                              child: TaskCard(
                                task: item,
                                currentStatus: item.currentStatus,
                                isDarkMode: isDarkMode,
                                name: item.name.capitalizeFirstLetter(),
                                index: index,
                                days: notifier.getDaysFromToday(item.endDate),
                              ),
                            );
                          },
                          separatorBuilder: (context, index) => SizeBoxH(16),
                          itemCount: notifier.pendingTasks.length,
                        )
                      : ListView.separated(
                          padding: EdgeInsets.only(bottom: 16, left: 16, right: 16),
                          shrinkWrap: true,
                          physics: NeverScrollableScrollPhysics(),
                          itemBuilder: (context, index) {
                            final item = notifier.completedTasks[index];
                            return ZoomIn(
                              child: TaskCard(
                                task: item,
                                currentStatus: item.currentStatus,
                                isDarkMode: isDarkMode,
                                name: item.name.capitalizeFirstLetter(),
                                index: index,
                                days: notifier.getDaysFromToday(item.endDate),
                              ),
                            );
                          },
                          separatorBuilder: (context, index) => SizeBoxH(16),
                          itemCount: notifier.completedTasks.length,
                        ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
