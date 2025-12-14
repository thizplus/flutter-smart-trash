import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/classification_result.dart';
import '../repositories/trash_repository.dart';

class ClassifyTrash implements UseCase<ClassificationResult, ClassifyTrashParams> {
  final TrashRepository repository;

  ClassifyTrash(this.repository);

  @override
  Future<Either<Failure, ClassificationResult>> call(ClassifyTrashParams params) {
    return repository.classifyTrash(
      deviceId: params.deviceId,
      imageUrl: params.imageUrl,
      latitude: params.latitude,
      longitude: params.longitude,
    );
  }
}

class ClassifyTrashParams {
  final String deviceId;
  final String imageUrl;
  final double latitude;
  final double longitude;

  ClassifyTrashParams({
    required this.deviceId,
    required this.imageUrl,
    required this.latitude,
    required this.longitude,
  });
}
