import 'package:dio/dio.dart';
import 'package:stacked/stacked.dart';
import 'package:stackedbasic/app/app.router.dart';
import 'package:stackedbasic/app/utils.dart';
import 'package:stackedbasic/models/RespProductsAll.dart';

class Homeviewmodel extends BaseViewModel {
  List<Products>? plist = [];
  late num id;

  Homeviewmodel(this.id);

  void init() {
    fetchproducts();
  }

  Future<void> fetchproducts() async {
        setBusy(true);
        try {
          plist = await apiservice.getProductsAll();
          if(plist==null){
            setError("No Data Found");
          }
          setBusy(false);
        } on DioException catch (e) {
          setBusy(false);
          setError(e.message);
        } catch (e) {
          setBusy(false);
          setError(e);
        }
  }

  Future<void> logout() async {
    await userservice.logout();
    navigationService.pushNamedAndRemoveUntil(Routes.loginview);
  }
}
