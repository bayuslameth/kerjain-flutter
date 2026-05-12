import 'package:dio/dio.dart';
import '../../../core/network/api_client.dart';
import '../../../core/network/api_endpoints.dart';
import '../../../core/storage/local_storage.dart';
import '../models/user_model.dart';
import 'dart:convert';

class AuthRepository {
  final ApiClient _apiClient;
  final LocalStorage _localStorage;

  AuthRepository({
    required ApiClient apiClient,
    required LocalStorage localStorage,
  })  : _apiClient = apiClient,
        _localStorage = localStorage;

  Future<UserModel> login(String email, String password) async {
    try {
      // Mocking for now as the actual backend might not be available
      await Future.delayed(const Duration(seconds: 2));
      if (email == 'error@test.com') {
        throw Exception('Email atau password salah');
      }

      final token = 'dummy_token_123';
      final user = UserModel(
        id: 1,
        name: 'Test User',
        email: email,
        role: 'client',
      );

      await _localStorage.saveToken(token);
      await _localStorage.saveUser(jsonEncode(user.toJson()));

      return user;
    } catch (e) {
      rethrow;
    }
  }

  Future<UserModel> register(String name, String email, String password, String role) async {
    try {
      await Future.delayed(const Duration(seconds: 2));
      
      final token = 'dummy_token_123';
      final user = UserModel(
        id: 1,
        name: name,
        email: email,
        role: role,
      );

      await _localStorage.saveToken(token);
      await _localStorage.saveUser(jsonEncode(user.toJson()));

      return user;
    } catch (e) {
      rethrow;
    }
  }

  Future<void> logout() async {
    try {
      // await _apiClient.dio.post(ApiEndpoints.logout);
    } catch (e) {
      // Ignore errors on logout
    } finally {
      await _localStorage.clearAll();
    }
  }

  Future<UserModel> getMe() async {
    try {
      final userStr = await _localStorage.getUser();
      if (userStr != null) {
        return UserModel.fromJson(jsonDecode(userStr));
      }
      throw Exception('Not found');
    } catch (e) {
      rethrow;
    }
  }
}
