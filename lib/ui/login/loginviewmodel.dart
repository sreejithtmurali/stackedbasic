import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:stacked/stacked.dart';

import '../../app/app.router.dart';
import '../../app/utils.dart';

class Loginviewmodel extends BaseViewModel {
  TextEditingController email = TextEditingController();
  TextEditingController pwd = TextEditingController();
  final formkey = GlobalKey<FormState>();

  @override
  void dispose() {
    email.dispose();
    pwd.dispose();
    super.dispose();
  }

  void init() {}

  Future<void> login() async {
    if (formkey.currentState!.validate()) {
      setBusy(true);
      try {
        var user = await apiservice.login(
          email: email.text.trim(),
          password: pwd.text.trim(),
        );

        if (user != null) {
          SmartDialog.showToast("Login Successful");
          await userservice.saveUser(user);
          navigationService.replaceWith(Routes.homeview,arguments: HomeviewArguments(id: user.id!));
        } else {
          SmartDialog.showToast("Login failed. Please check your credentials.");
        }
      } catch (e) {
        SmartDialog.showToast("An unexpected error occurred");
        setError(e.toString());
      } finally {
        setBusy(false);
      }
    }
  }
}
