import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';
import 'package:souq_mart/core/resources/constants_manager.dart';

@lazySingleton
class ApiManager {
  late Dio dio;

  ApiManager() {
    dio = Dio();
    _initializeInterceptors();
  }

  void _initializeInterceptors() {
    dio.interceptors.add(PrettyDioLogger());
    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          options.baseUrl = ConstantsManager.BASE_URL;
          // Runs before the request is sent
          print("➡️ Sending request to: ${options.uri}");
          // Add headers (e.g., token)
          options.headers['Authorization'] = 'Bearer YOUR_TOKEN';
          return handler.next(options); // continue
        },
        onResponse: (response, handler) {
          // Runs when a response is received
          print("✅ Response: ${response.statusCode}");
          return handler.next(response); // continue
        },
        onError: (DioException e, handler) {
          // Runs on error
          print("❌ Error: ${e.message}");
          return handler.next(e); // continue
        },
      ),
    );
  }

  Future<Response> getData({
    required String endPoint,
    Map<String, dynamic>? params,
    Map<String, dynamic>? header,
  }) {
    return dio.get(
      endPoint,
      queryParameters: params,
      options: Options(headers: header),
    );
  }

  Future<Response> postData({
    required String endPoint,
    Map<String, dynamic>? body,
    Map<String, dynamic>? header,
  }) {
    return dio.post(
      endPoint,
      data: body,
      options: Options(headers: header),
    );
  }

  Future<Response> putData({
    required String endPoint,
    Map<String, dynamic>? body,
    Map<String, dynamic>? header,
  }) {
    return dio.put(
      endPoint,
      data: body,
      options: Options(headers: header),
    );
  }

  Future<Response> deleteData({
    required String endPoint,
    Map<String, dynamic>? body,
    Map<String, dynamic>? header,
  }) {
    return dio.delete(
      endPoint,
      data: body,
      options: Options(headers: header),
    );
  }
}
