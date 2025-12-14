import 'package:flutter/material.dart';
import '../../domain/entities/classification_result.dart';

class ResultCard extends StatelessWidget {
  final ClassificationResult result;

  const ResultCard({super.key, required this.result});

  Color _getBinColor(int binNumber) {
    switch (binNumber) {
      case 1: return Colors.brown; // Cardboard
      case 2: return Colors.green; // Glass
      case 3: return Colors.grey; // Metal
      case 4: return Colors.blue; // Paper
      case 5: return Colors.orange; // Plastic
      case 6: return Colors.black54; // Trash
      default: return Colors.grey;
    }
  }

  IconData _getBinIcon(int binNumber) {
    switch (binNumber) {
      case 1: return Icons.inventory_2; // Cardboard
      case 2: return Icons.local_drink; // Glass
      case 3: return Icons.hardware; // Metal
      case 4: return Icons.description; // Paper
      case 5: return Icons.shopping_bag; // Plastic
      case 6: return Icons.delete; // Trash
      default: return Icons.help;
    }
  }

  @override
  Widget build(BuildContext context) {
    final color = _getBinColor(result.binNumber);

    return Card(
      elevation: 8,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // L0 Detection Info (แสดงเสมอ ไม่ว่าจะเจอหรือไม่)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: result.l0Detected ? Colors.blue.shade50 : Colors.orange.shade50,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    result.l0Detected ? Icons.visibility : Icons.visibility_off,
                    color: result.l0Detected ? Colors.blue : Colors.orange,
                    size: 20,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    result.l0Detected
                        ? 'L0: ${result.l0Label}'
                        : 'L0: ไม่พบวัตถุ',
                    style: TextStyle(
                      color: result.l0Detected ? Colors.blue.shade700 : Colors.orange.shade700,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  if (result.l0Detected && result.l0Confidence != null) ...[
                    const SizedBox(width: 8),
                    Text(
                      '(${(result.l0Confidence! * 100).toStringAsFixed(1)}%)',
                      style: TextStyle(color: Colors.blue.shade400),
                    ),
                  ],
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Bin Icon
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: color.withAlpha(25),
                shape: BoxShape.circle,
              ),
              child: Icon(
                _getBinIcon(result.binNumber),
                size: 64,
                color: color,
              ),
            ),
            const SizedBox(height: 16),

            // Bin Number
            Text(
              'ถังหมายเลข ${result.binNumber}',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
            const SizedBox(height: 8),

            // Bin Label
            Text(
              result.binLabel,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 16),

            // Category & Confidence
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    result.category.toUpperCase(),
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      letterSpacing: 1,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Text(
                    '${(result.confidence * 100).toStringAsFixed(1)}%',
                    style: TextStyle(
                      color: result.confidence >= 0.7
                          ? Colors.green
                          : Colors.orange,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),

            // Message
            if (result.message.isNotEmpty) ...[
              const SizedBox(height: 16),
              Text(
                result.message,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.grey.shade600,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
