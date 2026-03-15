import 'package:dio/dio.dart';
import 'package:task_nutriiya/constant/api_constant.dart';

class ApiClient {

  final Dio _dio = Dio(
    BaseOptions(
      baseUrl: ApiConstants.baseUrl,
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
    ),
  );

  Future<Response> getRequest(
    String path, {
    Map<String, dynamic>? queryParameters,
  }) async {
    try {
      final response = await _dio.get(
        path,
        queryParameters: queryParameters,
      );

      return response;
    } on DioException catch (e) {
      throw Exception(e.message);
    }
  }
}