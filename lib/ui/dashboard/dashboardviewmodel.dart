import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:intl/intl.dart';
import 'package:stacked/stacked.dart';

import '../../app/utils.dart';
import '../../models/Category.dart';

enum Taskfilter { all, today, upcoming, completed }

class DashboardViewModel extends BaseViewModel {
  List<Task> _allTasks = [];
  List<Task> get allTasks => _applySearch(_allTasks);
  List<Task> get todaystask => _applySearch(_allTasks.where(_isToday).toList());
  List<Task> get upcommingtask => _applySearch(_allTasks.where(_isUpComming).toList());
  List<Task> get completedtakss => _applySearch(_allTasks.where((task)=>task.iscompleted).toList());
  List<Category> categories = [
    Category(
      catid: 1,
      catname: 'Personal',
      catimage: FontAwesomeIcons.person,
      color: Colors.red,
    ),
    Category(
      catid: 2,
      catname: 'Work',
      catimage: FontAwesomeIcons.briefcase,
      color: Colors.blue,
    ),
    Category(
      catid: 3,
      catname: 'Study',
      catimage: FontAwesomeIcons.book,
      color: Colors.green,
    ),
    Category(
      catid: 4,
      catname: 'Shopping',
      catimage: FontAwesomeIcons.cartShopping,
      color: Colors.purple,
    ),
    Category(
      catid: 5,
      catname: 'Bills',
      catimage: FontAwesomeIcons.fileInvoiceDollar,
      color: Colors.yellow,
    ),
  ];
  Taskfilter selectedFilter = Taskfilter.all;
  String _searchText = "";
  //filtedtasks
  List<Task> get filterdTasks {
    switch(selectedFilter){
      case Taskfilter.today :return todaystask;
      case Taskfilter.upcoming :return upcommingtask;
      case Taskfilter.completed :return completedtakss;
      default :return allTasks;
    }
  }
  Future<void> init() async {
    await loadTask();
  }

  //search
  void search(String value) {
    _searchText = value.toLowerCase();
    notifyListeners();
  }

  List<Task> _applySearch(List<Task> list) {
    if (_searchText.isEmpty) return list;
    return list.where((task) {
      return task.title.toLowerCase().contains(_searchText) ||
          task.description.toLowerCase().contains(_searchText);
    }).toList();
  }

  //if user changing tabs  we needto update selectedFilter
  void changeFilter(Taskfilter filter) {
    selectedFilter = filter;
    notifyListeners();
  }

  //
  Future<void> toggleCompletetask(Task task) async {
    if (task.id == null) return;
    task.iscompleted=!task.iscompleted;
    await databaseservice.updateTask(task);
    loadTask();
  }

  Future<void> loadTask() async {
    setBusy(true);
    _allTasks
      ..clear()
      ..addAll(await databaseservice.getTasks());
    sortTask();
    setBusy(false);
    notifyListeners();
  }

  //sort task by date
  void sortTask() {
    _allTasks.sort((a, b) {
      try {
        final date1 = DateFormat("yyyy-MM-dd").parse(a.date);
        final date2 = DateFormat("yyyy-MM-dd").parse(b.date);
        return date1.compareTo(date2);
      } catch (e) {
        return 0;
      }
    });
  }

//delete task
Future<void> deleteTask(Task task) async {
    if(task.id==null)return;
    await databaseservice.deleteTask(task.id!);
    await loadTask();
}
  //refresh
Future<void> refresh() async {
   return await loadTask();
}

// filter methosds for day wise
bool _isToday(Task task){
    if(task.iscompleted) return false;
    try{
      final taskdate=DateFormat("yyyy-MM-dd").parse(task.date);
      final today=DateTime.now();
      return taskdate.year==today.year&& taskdate.month==today.month&&taskdate.day==today.day;
    }
    catch(e){
      print(e);
      return false;
    }
}
// upcomming

  bool _isUpComming(Task task){
    if(task.iscompleted) return false;
    try{
      final taskdate=DateFormat("yyyy-MM-dd").parse(task.date);
      final today=DateTime.now();
      final current=DateTime(today.year,today.month,today.day);
      return taskdate.isAfter(current);
    }
    catch(e){
      print(e);
      return false;
    }
  }
  //counts
  int get totalCount=>_allTasks.length;
  int get todaycount=>_allTasks.where(_isToday).length;
  int get upcomingcount=>_allTasks.where(_isUpComming).length;
  int get highpriorityCount=>_allTasks.where((e){
    return e.priority.toLowerCase()=="high" && !e.iscompleted;
  }).length;



}
