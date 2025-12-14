import 'package:equatable/equatable.dart';

class UploadUrl extends Equatable {
  final String uploadUrl;
  final String imageUrl;
  final int expiresIn;

  const UploadUrl({
    required this.uploadUrl,
    required this.imageUrl,
    required this.expiresIn,
  });

  @override
  List<Object?> get props => [uploadUrl, imageUrl, expiresIn];
}
