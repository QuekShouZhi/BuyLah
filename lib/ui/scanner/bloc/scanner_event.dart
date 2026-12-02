part of 'scanner_bloc.dart';

abstract class ScannerEvent extends Equatable {
  const ScannerEvent();

  @override
  List<Object?> get props => [];
}

/// Load the receipt preview and the AI lookup result.
class ScannerStarted extends ScannerEvent {
  const ScannerStarted();
}

/// Switch between "Scan Receipt" and "AI Item Lookup".
class ScannerModeChanged extends ScannerEvent {
  final bool isLookupMode;
  const ScannerModeChanged({required this.isLookupMode});

  @override
  List<Object?> get props => [isLookupMode];
}

/// The user captured a receipt (simulated until real OCR is wired in).
class ScannerReceiptScanned extends ScannerEvent {
  const ScannerReceiptScanned();
}

/// The scanned receipt was passed on to the dashboard; reset the scanner.
class ScannerReceiptHandled extends ScannerEvent {
  const ScannerReceiptHandled();
}
