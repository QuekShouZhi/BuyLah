part of 'scanner_bloc.dart';

enum ScannerStatus { ready, receiptScanned }

class ScannerState extends Equatable {
  final ScannerStatus status;
  final bool isLookupMode;
  final ReceiptScan? receiptPreview;
  final ReceiptScan? scannedReceipt;
  final ItemLookupResult? lookupResult;

  const ScannerState({
    this.status = ScannerStatus.ready,
    this.isLookupMode = false,
    this.receiptPreview,
    this.scannedReceipt,
    this.lookupResult,
  });

  ScannerState copyWith({
    ScannerStatus? status,
    bool? isLookupMode,
    ReceiptScan? receiptPreview,
    ReceiptScan? scannedReceipt,
    ItemLookupResult? lookupResult,
    bool clearScannedReceipt = false,
  }) {
    return ScannerState(
      status: status ?? this.status,
      isLookupMode: isLookupMode ?? this.isLookupMode,
      receiptPreview: receiptPreview ?? this.receiptPreview,
      scannedReceipt: clearScannedReceipt ? null : (scannedReceipt ?? this.scannedReceipt),
      lookupResult: lookupResult ?? this.lookupResult,
    );
  }

  @override
  List<Object?> get props =>
      [status, isLookupMode, receiptPreview, scannedReceipt, lookupResult];
}
