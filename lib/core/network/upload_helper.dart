import 'dart:io';
import 'package:dio/dio.dart';
import 'api_client.dart';

class UploadHelper {
  static Future<String?> uploadImage(File file, String endpoint, ApiClient apiClient) async {
    try {
      final fileName = file.path.split('/').last;
      FormData formData = FormData.fromMap({
        'image': await MultipartFile.fromFile(file.path, filename: fileName),
      });

      final response = await apiClient.post(
        endpoint,
        data: formData,
        // In actual implementation ApiClient should support passing custom headers or options
      );
      
      if (response != null && response['url'] != null) {
        return response['url'];
      }
      return null;
    } catch (e) {
      return null;
    }
  }
}
