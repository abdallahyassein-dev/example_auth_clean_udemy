import 'package:example_auth_clean_udemy/features/auth/data/model/login_response_model.dart';
import 'package:dio/dio.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

abstract class BaseRemoteLoginDataSource {
  Future<LoginResponseModel> login(String username, String password);
}

class RemoteLoginDataSource extends BaseRemoteLoginDataSource {
  final Dio dio;

  RemoteLoginDataSource(this.dio);
  @override
  Future<LoginResponseModel> login(String username, String password) async {
    try {
      dio.interceptors.add(
        PrettyDioLogger(responseBody: true, requestBody: true),
      );
      final response = await dio.post(
        'https://fakestoreapi.com/auth/login',
        data: {'username': username, 'password': password},
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        return LoginResponseModel.fromJson(response.data);
      } else {
        throw Exception('Failed to Login User');
      }
    } catch (e) {
      rethrow;
    }
  }
}
