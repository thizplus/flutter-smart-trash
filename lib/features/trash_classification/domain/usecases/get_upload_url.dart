import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/upload_url.dart';
import '../repositories/trash_repository.dart';

class GetUploadUrl implements UseCase<UploadUrl, String> {
  final TrashRepository repository;

  GetUploadUrl(this.repository);

  @override
  Future<Either<Failure, UploadUrl>> call(String deviceId) {
    return repository.getUploadUrl(deviceId);
  }
}
