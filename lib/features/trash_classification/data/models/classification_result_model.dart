import '../../domain/entities/classification_result.dart';

class ClassificationResultModel extends ClassificationResult {
  const ClassificationResultModel({
    required super.id,
    required super.category,
    required super.confidence,
    required super.binNumber,
    required super.binLabel,
    required super.message,
    super.l0Detected,
    super.l0Label,
    super.l0Confidence,
    super.classifyError,
  });

  factory ClassificationResultModel.fromJson(Map<String, dynamic> json) {
    final data = json['data'] ?? json;
    return ClassificationResultModel(
      id: data['id'] ?? '',
      category: data['category'] ?? 'unknown',
      confidence: (data['confidence'] ?? 0.0).toDouble(),
      binNumber: data['bin_number'] ?? 0,
      binLabel: data['bin_label'] ?? 'ไม่ทราบ',
      message: data['message'] ?? '',
      l0Detected: data['l0_detected'] ?? false,
      l0Label: data['l0_label'],
      l0Confidence: data['l0_confidence']?.toDouble(),
      classifyError: data['classify_error'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'category': category,
      'confidence': confidence,
      'bin_number': binNumber,
      'bin_label': binLabel,
      'message': message,
      'l0_detected': l0Detected,
      'l0_label': l0Label,
      'l0_confidence': l0Confidence,
      'classify_error': classifyError,
    };
  }
}
