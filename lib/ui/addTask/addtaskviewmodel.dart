import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:intl/intl.dart';
import 'package:stacked/stacked.dart';

import '../../app/utils.dart';
import '../../models/Category.dart';

class Addtaskviewmodel extends BaseViewModel {
  final TextEditingController titlecontroller = TextEditingController();
  final TextEditingController descriptioncontroller = TextEditingController();
  final TextEditingController datecontroller = TextEditingController();
  final TextEditingController timecontroller = TextEditingController();
  final formkey = GlobalKey<FormState>();

  int selectedCategoryindex = 0;
  String selectedPriority = 'Medium';

  DateTime selecteddate = DateTime.now();
  TimeOfDay selectedtime = TimeOfDay.now();
  bool isEdit = false;
  Task? existingtask;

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

  void init({Task? task}) {
    if (task != null) {
      isEdit = true;
      existingtask = task;
      titlecontroller.text = task.title;
      descriptioncontroller.text = task.description;
      datecontroller.text = task.date;
      timecontroller.text = task.time;
      selectedPriority = task.priority;
      
      // Find category index by catid
      selectedCategoryindex = categories.indexWhere((c) => c.catid == task.catid);
      if (selectedCategoryindex == -1) selectedCategoryindex = 0;
      
      try {
        selecteddate = DateFormat('yyyy-MM-dd').parse(task.date);
      } catch (e) {
        print('Error parsing date: $e');
      }
    } else {
      datecontroller.text = DateFormat('yyyy-MM-dd').format(selecteddate);
      // timecontroller.text is left empty until picked or set to a default
    }
    notifyListeners();
  }

  void selectCategory(int index) {
    selectedCategoryindex = index;
    notifyListeners();
  }

  void selectPriority(String priority) {
    selectedPriority = priority;
    notifyListeners();
  }

  void pickdate(BuildContext context) async {
    final date = await showDatePicker(
      context: context,
      initialDate: selecteddate,
      firstDate: DateTime.now().subtract(const Duration(days: 365)),
      lastDate: DateTime(2030),
    );
    if (date != null) {
      selecteddate = date;
      datecontroller.text = DateFormat('yyyy-MM-dd').format(date);
      notifyListeners();
    }
  }

  void picktime(BuildContext context) async {
    final time = await showTimePicker(
      context: context,
      initialTime: selectedtime,
    );
    if (time != null) {
      selectedtime = time;
      timecontroller.text = time.format(context);
      notifyListeners();
    }
  }

  Future<void> saveTask() async {
    if (formkey.currentState!.validate()) {
      final task = Task(
        id: isEdit ? existingtask!.id : null,
        title: titlecontroller.text.trim(),
        description: descriptioncontroller.text.trim(),
        catid: categories[selectedCategoryindex].catid,
        date: DateFormat('yyyy-MM-dd').format(selecteddate),
        time: timecontroller.text,
        priority: selectedPriority,
        iscompleted: isEdit ? existingtask!.iscompleted : false,
      );

      try {
        if (isEdit) {
          await databaseservice.updateTask(task);
        } else {
          await databaseservice.insertTask(task);
        }
        navigationService.back();
      } catch (e) {
        print(e);
      }
    }
  }
}
