import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';

import 'api_client.dart';

class UploadHelper {
  UploadHelper._();

  static Future<String?> uploadImage({
    required File file,
    required String endpoint,
    required ApiClient apiClient,
    String fieldName = 'image',
  }) async {
    try {
      final fileName = file.path.split('/').last;

      final formData = FormData.fromMap({
        fieldName: await MultipartFile.fromFile(file.path, filename: fileName),
      });

      final response = await apiClient.post(endpoint, data: formData);

      if (response == null) {
        return null;
      }

      if (response['url'] != null) {
        return response['url'];
      }

      return null;
    } on DioException catch (e) {
      debugPrint('UPLOAD ERROR: ${e.response?.data}');
      return null;
    } catch (e) {
      debugPrint('UPLOAD ERROR: $e');
      return null;
    }
  }
}
