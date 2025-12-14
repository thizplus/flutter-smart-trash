import '../../domain/entities/upload_url.dart';

class UploadUrlModel extends UploadUrl {
  const UploadUrlModel({
    required super.uploadUrl,
    required super.imageUrl,
    required super.expiresIn,
  });

  factory UploadUrlModel.fromJson(Map<String, dynamic> json) {
    final data = json['data'] ?? json;
    return UploadUrlModel(
      uploadUrl: data['upload_url'] ?? '',
      imageUrl: data['image_url'] ?? '',
      expiresIn: data['expires_in'] ?? 900,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'upload_url': uploadUrl,
      'image_url': imageUrl,
      'expires_in': expiresIn,
    };
  }
}
