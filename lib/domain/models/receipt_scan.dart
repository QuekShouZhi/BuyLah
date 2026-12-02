import 'package:equatable/equatable.dart';

import 'receipt_line.dart';

/// Parsed result of a scanned receipt (will come from Gemini OCR later).
class ReceiptScan extends Equatable {
  final String storeName;
  final List<ReceiptLine> lines;
  final Map<String, double> categoryBreakdown;

  const ReceiptScan({
    required this.storeName,
    required this.lines,
    required this.categoryBreakdown,
  });

  double get total => lines.fold(0.0, (sum, line) => sum + line.amount);

  @override
  List<Object?> get props => [storeName, lines, categoryBreakdown];
}
