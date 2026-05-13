import 'package:dio/dio.dart';

import '../storage/local_storage.dart';
import 'api_endpoints.dart';

class ApiClient {
  final Dio dio;
  final LocalStorage _storage;

  ApiClient({required LocalStorage storage})
    : _storage = storage,
      dio = Dio(
        BaseOptions(
          baseUrl: ApiEndpoints.baseUrl,
          connectTimeout: const Duration(seconds: 30),
          receiveTimeout: const Duration(seconds: 30),
          headers: {
            'Content-Type': 'application/json',
            'Accept': 'application/json',
          },
        ),
      ) {
    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          final token = await _storage.getToken();

          if (token != null) {
            options.headers['Authorization'] = 'Bearer $token';
          }

          return handler.next(options);
        },
        onError: (DioException e, handler) async {
          if (e.response?.statusCode == 401) {
            await _storage.clearAll();
          }

          return handler.next(e);
        },
      ),
    );
  }

  // GET
  Future<dynamic> get(
    String endpoint, {
    Map<String, dynamic>? queryParameters,
  }) async {
    final response = await dio.get(endpoint, queryParameters: queryParameters);

    return response.data;
  }

  // POST
  Future<dynamic> post(
    String endpoint, {
    dynamic data,
    Options? options,
  }) async {
    final response = await dio.post(endpoint, data: data, options: options);

    return response.data;
  }

  // PUT
  Future<dynamic> put(String endpoint, {dynamic data}) async {
    final response = await dio.put(endpoint, data: data);

    return response.data;
  }

  // DELETE
  Future<dynamic> delete(String endpoint) async {
    final response = await dio.delete(endpoint);

    return response.data;
  }
}
