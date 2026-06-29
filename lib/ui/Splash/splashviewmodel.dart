import 'package:stacked/stacked.dart';
import 'package:stackedbasic/app/app.router.dart';
import 'package:stackedbasic/app/utils.dart';

class SplashviewModel extends BaseViewModel {
  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
  }

  Future<void> init() async {
    var user = await userservice.getUser();
    await Future.delayed(Duration(seconds: 4));
    if (user != null) {
      navigationService.replaceWith(Routes.dashboardview);
    } else {
      navigationService.pushNamedAndRemoveUntil(Routes.onboardingView);
    }
  }
}
