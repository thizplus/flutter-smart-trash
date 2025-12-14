import 'package:equatable/equatable.dart';

class ClassificationResult extends Equatable {
  final String id;
  final String category;
  final double confidence;
  final int binNumber;
  final String binLabel;
  final String message;
  final bool l0Detected;
  final String? l0Label;
  final double? l0Confidence;
  final String? classifyError;

  const ClassificationResult({
    required this.id,
    required this.category,
    required this.confidence,
    required this.binNumber,
    required this.binLabel,
    required this.message,
    this.l0Detected = false,
    this.l0Label,
    this.l0Confidence,
    this.classifyError,
  });

  bool get isRejected => category == 'rejected';

  bool get hasL0Detection => l0Detected && l0Label != null && l0Label!.isNotEmpty;

  @override
  List<Object?> get props => [
        id,
        category,
        confidence,
        binNumber,
        binLabel,
        message,
        l0Detected,
        l0Label,
        l0Confidence,
        classifyError,
      ];
}
