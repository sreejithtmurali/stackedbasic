


import 'package:stacked_services/stacked_services.dart';
import 'package:stackedbasic/service/apiService.dart';
import 'package:stackedbasic/service/databaseservice.dart';
import 'package:stackedbasic/service/userservice.dart';

import 'app.locator.dart';

NavigationService get navigationService => locator<NavigationService>();
Apiservice get apiservice => locator<Apiservice>();
UserService get userservice => locator<UserService>();
Databaseservice get databaseservice => locator<Databaseservice>();