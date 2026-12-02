part of 'scanner_bloc.dart';

enum ScannerStatus { ready, receiptScanned }

enum ScannerMode { receipt, item }

class ScannerState extends Equatable {
  final ScannerStatus status;
  final ScannerMode mode;
  final ReceiptScan? receiptPreview;
  final ReceiptScan? scannedReceipt;
  final ItemLookupResult? scannedItem;
  final List<ChatMessage> questions;
  final List<String> questionPrompts;
  final bool isListening;
  final bool isAnswering;

  const ScannerState({
    this.status = ScannerStatus.ready,
    this.mode = ScannerMode.receipt,
    this.receiptPreview,
    this.scannedReceipt,
    this.scannedItem,
    this.questions = const [],
    this.questionPrompts = const [],
    this.isListening = false,
    this.isAnswering = false,
  });

  ScannerState copyWith({
    ScannerStatus? status,
    ScannerMode? mode,
    ReceiptScan? receiptPreview,
    ReceiptScan? scannedReceipt,
    ItemLookupResult? scannedItem,
    List<ChatMessage>? questions,
    List<String>? questionPrompts,
    bool? isListening,
    bool? isAnswering,
    bool clearScannedReceipt = false,
    bool clearScannedItem = false,
  }) {
    return ScannerState(
      status: status ?? this.status,
      mode: mode ?? this.mode,
      receiptPreview: receiptPreview ?? this.receiptPreview,
      scannedReceipt: clearScannedReceipt ? null : (scannedReceipt ?? this.scannedReceipt),
      scannedItem: clearScannedItem ? null : (scannedItem ?? this.scannedItem),
      questions: questions ?? this.questions,
      questionPrompts: questionPrompts ?? this.questionPrompts,
      isListening: isListening ?? this.isListening,
      isAnswering: isAnswering ?? this.isAnswering,
    );
  }

  @override
  List<Object?> get props => [
        status,
        mode,
        receiptPreview,
        scannedReceipt,
        scannedItem,
        questions,
        questionPrompts,
        isListening,
        isAnswering,
      ];
}
