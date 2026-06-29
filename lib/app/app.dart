import 'package:stacked/stacked_annotations.dart';
import 'package:stacked_services/stacked_services.dart';
import 'package:stackedbasic/ui/Splash/splashview.dart';
import 'package:stackedbasic/ui/addTask/addtaskview.dart';
import 'package:stackedbasic/ui/home/homeview.dart';
import 'package:stackedbasic/ui/login/loginview.dart';

import '../service/apiService.dart';
import '../service/databaseservice.dart';
import '../service/userservice.dart';
import '../ui/dashboard/dashboardView.dart';
import '../ui/onboarding/onboardingview.dart';

@StackedApp(
  routes: [
    MaterialRoute(page: Splashview,initial: true ),
    MaterialRoute(page: Loginview),
    MaterialRoute(page: Homeview),
    MaterialRoute(page: Dashboardview),
    MaterialRoute(page: OnboardingView),
    MaterialRoute(page: AddTaskView),
  ],
  dependencies: [
    LazySingleton(classType: NavigationService),
    LazySingleton(classType: Apiservice),
    LazySingleton(classType: UserService),
    LazySingleton(classType: Databaseservice),
  ],
)
class AppSetUp {}