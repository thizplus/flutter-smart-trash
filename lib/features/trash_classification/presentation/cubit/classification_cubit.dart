import 'dart:typed_data';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/config/app_config.dart';
import '../../domain/usecases/get_upload_url.dart';
import '../../domain/usecases/upload_image.dart';
import '../../domain/usecases/classify_trash.dart';
import 'classification_state.dart';

class ClassificationCubit extends Cubit<ClassificationState> {
  final GetUploadUrl getUploadUrl;
  final UploadImage uploadImage;
  final ClassifyTrash classifyTrash;

  ClassificationCubit({
    required this.getUploadUrl,
    required this.uploadImage,
    required this.classifyTrash,
  }) : super(ClassificationInitial());

  Future<void> processImage(Uint8List imageBytes) async {
    final deviceConfig = AppConfig.device;

    // Step 1: Get upload URL
    emit(const ClassificationLoading(message: 'กำลังขอ URL...'));

    final urlResult = await getUploadUrl(deviceConfig.deviceId);

    await urlResult.fold(
      (failure) async {
        emit(ClassificationError(failure.message));
      },
      (uploadUrl) async {
        // Step 2: Upload image
        emit(const ClassificationLoading(message: 'กำลังอัพโหลดภาพ...'));

        final uploadResult = await uploadImage(
          UploadImageParams(
            uploadUrl: uploadUrl.uploadUrl,
            imageBytes: imageBytes,
          ),
        );

        await uploadResult.fold(
          (failure) async {
            emit(ClassificationError(failure.message));
          },
          (_) async {
            // Step 3: Classify
            emit(const ClassificationLoading(message: 'กำลังวิเคราะห์...'));

            final classifyResult = await classifyTrash(
              ClassifyTrashParams(
                deviceId: deviceConfig.deviceId,
                imageUrl: uploadUrl.imageUrl,
                latitude: deviceConfig.latitude,
                longitude: deviceConfig.longitude,
              ),
            );

            classifyResult.fold(
              (failure) => emit(ClassificationError(failure.message)),
              (result) => emit(ClassificationSuccess(result)),
            );
          },
        );
      },
    );
  }

  void reset() {
    emit(ClassificationInitial());
  }
}
