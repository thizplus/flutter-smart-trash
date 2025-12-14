import 'dart:typed_data';
import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../entities/upload_url.dart';
import '../entities/classification_result.dart';

abstract class TrashRepository {
  Future<Either<Failure, UploadUrl>> getUploadUrl(String deviceId);

  Future<Either<Failure, bool>> uploadImage(String uploadUrl, Uint8List imageBytes);

  Future<Either<Failure, ClassificationResult>> classifyTrash({
    required String deviceId,
    required String imageUrl,
    required double latitude,
    required double longitude,
  });
}
