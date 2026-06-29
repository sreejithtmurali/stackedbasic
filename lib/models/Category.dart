import 'dart:ui';

import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class Category {
  String catname;
  FaIconData catimage;
  Color color;
  Category({required this.catname, required this.catimage, required this.color});
}

class Task{
  int id;
  String taskname;
  bool iscompleted;
  String date;
  String priority;
  Task({required this.id, required this.taskname, required this.iscompleted, required this.date, required this.priority});
}
