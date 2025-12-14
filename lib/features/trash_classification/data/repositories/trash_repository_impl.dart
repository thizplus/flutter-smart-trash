import 'dart:typed_data';
import 'package:dartz/dartz.dart';
import '../../../../core/errors/exceptions.dart';
import '../../../../core/errors/failures.dart';
import '../../domain/entities/upload_url.dart';
import '../../domain/entities/classification_result.dart';
import '../../domain/repositories/trash_repository.dart';
import '../datasources/trash_remote_datasource.dart';

class TrashRepositoryImpl implements TrashRepository {
  final TrashRemoteDataSource remoteDataSource;

  TrashRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, UploadUrl>> getUploadUrl(String deviceId) async {
    try {
      final result = await remoteDataSource.getUploadUrl(deviceId);
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, bool>> uploadImage(
    String uploadUrl,
    Uint8List imageBytes,
  ) async {
    try {
      final result = await remoteDataSource.uploadImage(uploadUrl, imageBytes);
      return Right(result);
    } on ServerException catch (e) {
      return Left(UploadFailure(e.message));
    } catch (e) {
      return Left(UploadFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, ClassificationResult>> classifyTrash({
    required String deviceId,
    required String imageUrl,
    required double latitude,
    required double longitude,
  }) async {
    try {
      final result = await remoteDataSource.classifyTrash(
        deviceId: deviceId,
        imageUrl: imageUrl,
        latitude: latitude,
        longitude: longitude,
      );
      return Right(result);
    } on ServerException catch (e) {
      return Left(ClassificationFailure(e.message));
    } catch (e) {
      return Left(ClassificationFailure(e.toString()));
    }
  }
}
