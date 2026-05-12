import 'package:dio/dio.dart';
import '../storage/local_storage.dart';
import 'api_endpoints.dart';

class ApiClient {
  final Dio dio;
  final LocalStorage _storage;

  ApiClient({required LocalStorage storage}) 
    : _storage = storage,
      dio = Dio(BaseOptions(
        baseUrl: ApiEndpoints.baseUrl,
        connectTimeout: const Duration(seconds: 30),
        receiveTimeout: const Duration(seconds: 30),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      )) {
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
}
