import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';
import 'package:stackedbasic/ui/dashboard/TaskCard.dart';
import 'package:stackedbasic/ui/dashboard/dashboardviewmodel.dart';

import '../../app/app.router.dart';
import '../../app/utils.dart';
import '../../models/Category.dart';

class Dashboardview extends StatelessWidget {
  const Dashboardview({super.key});

  @override
  Widget build(BuildContext context) {
    return ViewModelBuilder<DashboardViewModel>.reactive(
      onViewModelReady: (viewModel) => viewModel.init(),
      viewModelBuilder: () => DashboardViewModel(),
      builder: (context, viewModel, child) {
        return DefaultTabController(
          length: 4,
          child: Scaffold(
            backgroundColor: Color(0xffF6F7FB),
            appBar: AppBar(
              leading: CircleAvatar(
                backgroundImage: AssetImage("assets/images/logo.png"),
              ),
              title: Text(
                "Plan Your Day with Todo...",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: Colors.deepPurple,
                ),
              ),
              bottom: TabBar(
                onTap: (index) {
                  switch (index) {
                    case 0:
                      viewModel.changeFilter(Taskfilter.all);
                      break;
                    case 1:
                      viewModel.changeFilter(Taskfilter.today);
                      break;
                    case 2:
                      viewModel.changeFilter(Taskfilter.upcoming);
                      break;
                    case 3:
                      viewModel.changeFilter(Taskfilter.completed);
                      break;
                    default:
                      viewModel.changeFilter(Taskfilter.all);
                      break;
                  }
                },
                isScrollable: false,
                indicatorColor: Colors.deepPurple,
                labelColor: Colors.deepPurple,
                unselectedLabelColor: Colors.grey,
                labelStyle: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
                indicatorSize: TabBarIndicatorSize.tab,
                indicatorPadding: EdgeInsetsGeometry.all(8),
                indicator: BoxDecoration(
                  color: Colors.deepPurple.shade200,
                  borderRadius: BorderRadiusGeometry.circular(10),
                ),
                tabs: [
                  Tab(text: "All"),
                  Tab(text: "Today"),
                  Tab(text: "Upcoming"),
                  Tab(text: "Completed"),
                ],
              ),
            ),
            floatingActionButton: FloatingActionButton(
              onPressed: () {
                navigationService.navigateTo(Routes.addTaskView);
              },
              child: Icon(Icons.add),
            ),

            body: TabBarView(
              children: [
                _allTasks(viewModel),
                _TasksView(viewModel.todaystask, viewModel),
                _TasksView(viewModel.upcommingtask, viewModel),
                _TasksView(viewModel.completedtakss, viewModel),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _allTasks(DashboardViewModel viewModel) {
    return RefreshIndicator(
      onRefresh: () {
        return viewModel.refresh();
      },
      child: ListView(
        padding: EdgeInsetsGeometry.all(16),
        children: [
          if (viewModel.todaystask.isNotEmpty) ...[
            const Text(
              "Today's Task",
              style: TextStyle(fontWeight: .bold, fontSize: 20),
            ),
            SizedBox(height: 8),
            ...viewModel.todaystask.map(
              (task) => Taskcard(
                task: task,
                categories: viewModel.categories,
                onChanged: (_) {
                  viewModel.toggleCompletetask(task);
                },
                onEdit: () {
                  navigationService.navigateTo(
                    Routes.addTaskView,
                    arguments: AddTaskViewArguments(task: task),
                  );
                },
                onDelete: () {
                  viewModel.deleteTask(task);
                },
              ),
            ),
            SizedBox(height: 8),
          ],
          if (viewModel.upcommingtask.isNotEmpty) ...[
            const Text(
              "Upcomming Task",
              style: TextStyle(fontWeight: .bold, fontSize: 20),
            ),
            SizedBox(height: 8),
            ...viewModel.upcommingtask.map(
              (task) => Taskcard(
                task: task,
                categories: viewModel.categories,
                onChanged: (_) {
                  viewModel.toggleCompletetask(task);
                },
                onEdit: () {
                  navigationService.navigateTo(
                    Routes.addTaskView,
                    arguments: AddTaskViewArguments(task: task),
                  );
                },
                onDelete: () {
                  viewModel.deleteTask(task);
                },
              ),
            ),
            SizedBox(height: 8),
          ],
          if (viewModel.completedtakss.isNotEmpty) ...[
            const Text(
              "Completed Task",
              style: TextStyle(fontWeight: .bold, fontSize: 20),
            ),
            SizedBox(height: 8),
            ...viewModel.completedtakss.map(
              (task) => Taskcard(
                task: task,
                categories: viewModel.categories,
                onChanged: (_) {
                  viewModel.toggleCompletetask(task);
                },
                onEdit: () {
                  navigationService.navigateTo(
                    Routes.addTaskView,
                    arguments: AddTaskViewArguments(task: task),
                  );
                },
                onDelete: () {
                  viewModel.deleteTask(task);
                },
              ),
            ),
            SizedBox(height: 8),
          ],
        ],
      ),
    );
  }

  Widget _TasksView(List<Task> tasks, DashboardViewModel viewModel) {
    if (tasks.isEmpty) {
      return Center(child: Text("No Tasks Found"));
    }
    return ListView.builder(
      padding: EdgeInsets.all(16),
      itemCount: tasks.length,
      itemBuilder: (context, index) =>
          Taskcard(
            task: tasks[index],
            categories: viewModel.categories,
            onChanged: (_) {
              viewModel.toggleCompletetask(tasks[index]);
            },
            onEdit: () {
              navigationService.navigateTo(
                Routes.addTaskView,
                arguments: AddTaskViewArguments(task: tasks[index]),
              );
            },
            onDelete: () {
              viewModel.deleteTask(tasks[index]);
            },
          ),

    );
  }


}
