import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';
import 'package:stackedbasic/ui/dashboard/dashboardviewmodel.dart';

import '../../app/app.router.dart';
import '../../app/utils.dart';

class Dashboardview extends StatelessWidget {
  const Dashboardview({super.key});

  @override
  Widget build(BuildContext context) {
    return ViewModelBuilder<DashboardViewModel>.reactive(
      onViewModelReady: (viewModel) => viewModel.init(),
      viewModelBuilder: () => DashboardViewModel(),
      builder: (context, viewModel, child) {
        return Scaffold(
          appBar: AppBar(title: Text(" View")),
          floatingActionButton: FloatingActionButton(
            onPressed: () {
              navigationService.navigateTo(Routes.addTaskView);
            },
            child: Icon(Icons.add),
          ),
        );
      },
    );
  }
}
