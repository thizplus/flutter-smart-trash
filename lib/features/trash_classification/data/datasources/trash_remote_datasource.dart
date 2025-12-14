import 'dart:typed_data';
import 'package:dio/dio.dart';
import '../../../../core/constants/api_endpoints.dart';
import '../../../../core/errors/exceptions.dart';
import '../../../../core/network/dio_client.dart';
import '../models/upload_url_model.dart';
import '../models/classification_result_model.dart';

abstract class TrashRemoteDataSource {
  Future<UploadUrlModel> getUploadUrl(String deviceId);
  Future<bool> uploadImage(String uploadUrl, Uint8List imageBytes);
  Future<ClassificationResultModel> classifyTrash({
    required String deviceId,
    required String imageUrl,
    required double latitude,
    required double longitude,
  });
}

class TrashRemoteDataSourceImpl implements TrashRemoteDataSource {
  final DioClient dioClient;

  TrashRemoteDataSourceImpl({required this.dioClient});

  @override
  Future<UploadUrlModel> getUploadUrl(String deviceId) async {
    try {
      final response = await dioClient.get(
        ApiEndpoints.uploadUrl,
        queryParameters: {'device_id': deviceId},
      );

      if (response.statusCode == 200) {
        return UploadUrlModel.fromJson(response.data);
      } else {
        throw ServerException(
          'Failed to get upload URL',
          statusCode: response.statusCode,
        );
      }
    } on DioException catch (e) {
      throw ServerException(e.message ?? 'Network error');
    }
  }

  @override
  Future<bool> uploadImage(String uploadUrl, Uint8List imageBytes) async {
    try {
      final dio = Dio();
      final response = await dio.put(
        uploadUrl,
        data: Stream.fromIterable(imageBytes.map((e) => [e])),
        options: Options(
          headers: {
            'Content-Type': 'image/jpeg',
            'Content-Length': imageBytes.length,
          },
        ),
      );

      return response.statusCode == 200;
    } on DioException catch (e) {
      throw ServerException(e.message ?? 'Upload failed');
    }
  }

  @override
  Future<ClassificationResultModel> classifyTrash({
    required String deviceId,
    required String imageUrl,
    required double latitude,
    required double longitude,
  }) async {
    try {
      final response = await dioClient.post(
        ApiEndpoints.trash,
        data: {
          'device_id': deviceId,
          'image_url': imageUrl,
          'latitude': latitude,
          'longitude': longitude,
        },
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        return ClassificationResultModel.fromJson(response.data);
      } else {
        throw ServerException(
          'Classification failed',
          statusCode: response.statusCode,
        );
      }
    } on DioException catch (e) {
      throw ServerException(e.message ?? 'Network error');
    }
  }
}
