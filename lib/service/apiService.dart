import 'package:dio/dio.dart';
import 'package:logger/logger.dart';
import 'package:stackedbasic/app/utils.dart';
import 'package:stackedbasic/models/RespProductsAll.dart';
import 'package:stackedbasic/models/User.dart';

class Apiservice {
  late Dio _dio;
  final logger = Logger();

  Apiservice() {
    _dio = Dio(
      BaseOptions(
        baseUrl: "https://freeapi.luminartechnohub.com",
        connectTimeout: const Duration(seconds: 10),
        receiveTimeout: const Duration(seconds: 10),
        headers: {
          "Accept": "application/json",
          "Content-Type": "application/json",
        },
      ),
    );

    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          logger.i("Request [${options.method}] => PATH: ${options.path}");
          logger.i("Data: ${options.data}");
          handler.next(options);
        },
        onResponse: (response, handler) {
          logger.i(
            "Response [${response.statusCode}] => PATH: ${response.requestOptions.path}",
          );
          handler.next(response);
        },
        onError: (error, handler) {
          logger.e(
            "Error [${error.response?.statusCode}] => PATH: ${error.requestOptions.path}",
          );
          logger.e("Error Message: ${error.message}");
          handler.next(error);
        },
      ),
    );
  }

  Future<User?> login({required String email, required String password}) async {
    try {
      final response = await _dio.post(
        "/login",
        data: {"email": email, "password": password},
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        logger.d("statuscode:${response.statusCode}");
        return User.fromJson(response.data);
      }
      return null;
    } on DioException catch (e) {
      logger.e("DioException: ${e.message}");
      if (e.response != null) {
        logger.e("Response data: ${e.response?.data}");
      }
      rethrow;
    } catch (e) {
      logger.e("Generic Error: $e");
      rethrow;
    }
  }

  Future<List<Products>?> getProductsAll() async {
    try {
      final response =await _dio.get(
        "/products-all/",
        options: Options(headers: {"Authorization": "Bearer ${await userservice.getAccessKey()}"},
        ),
      );
      if(response.statusCode==200) {
        var allproducts = RespProductsAll.fromJson(response.data);
        return allproducts.data;
      }
      return null;
    } on DioException catch (e) {
      logger.e("DioException:${e.message}");
      rethrow;
    } catch (e) {
      logger.e("Error:${e}");
      rethrow;
    }
  }
}
