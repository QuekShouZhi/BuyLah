part of 'scanner_bloc.dart';

abstract class ScannerEvent extends Equatable {
  const ScannerEvent();

  @override
  List<Object?> get props => [];
}

/// Load the receipt preview and the item question chips.
class ScannerStarted extends ScannerEvent {
  const ScannerStarted();
}

/// Switch between "Scan Receipt" and "Scan Item".
class ScannerModeChanged extends ScannerEvent {
  final ScannerMode mode;
  const ScannerModeChanged(this.mode);

  @override
  List<Object?> get props => [mode];
}

/// The user captured a receipt (simulated until real OCR is wired in).
class ScannerReceiptScanned extends ScannerEvent {
  const ScannerReceiptScanned();
}

/// The scanned receipt was passed on to the dashboard; reset the scanner.
class ScannerReceiptHandled extends ScannerEvent {
  const ScannerReceiptHandled();
}

/// The camera identified an item (simulated).
class ScannerItemScanned extends ScannerEvent {
  const ScannerItemScanned();
}

/// Forget the scanned item and its Q&A so another can be scanned.
class ScannerItemCleared extends ScannerEvent {
  const ScannerItemCleared();
}

/// Ask a question about the scanned item.
class ScannerQuestionSent extends ScannerEvent {
  final String text;
  const ScannerQuestionSent(this.text);

  @override
  List<Object?> get props => [text];
}

/// Ask the question by voice.
class ScannerVoiceInputRequested extends ScannerEvent {
  const ScannerVoiceInputRequested();
}
