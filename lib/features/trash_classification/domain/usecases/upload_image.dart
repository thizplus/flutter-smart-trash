import 'dart:typed_data';
import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../repositories/trash_repository.dart';

class UploadImage implements UseCase<bool, UploadImageParams> {
  final TrashRepository repository;

  UploadImage(this.repository);

  @override
  Future<Either<Failure, bool>> call(UploadImageParams params) {
    return repository.uploadImage(params.uploadUrl, params.imageBytes);
  }
}

class UploadImageParams {
  final String uploadUrl;
  final Uint8List imageBytes;

  UploadImageParams({
    required this.uploadUrl,
    required this.imageBytes,
  });
}
