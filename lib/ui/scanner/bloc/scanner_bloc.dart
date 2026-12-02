import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../data/repositories/grocery_repository.dart';
import '../../../domain/models/item_lookup_result.dart';
import '../../../domain/models/receipt_scan.dart';

part 'scanner_event.dart';
part 'scanner_state.dart';

class ScannerBloc extends Bloc<ScannerEvent, ScannerState> {
  final GroceryRepository _repository;

  ScannerBloc({required this._repository}) : super(const ScannerState()) {
    on<ScannerStarted>(_onStarted);
    on<ScannerModeChanged>(_onModeChanged);
    on<ScannerReceiptScanned>(_onReceiptScanned);
    on<ScannerReceiptHandled>(_onReceiptHandled);
  }

  Future<void> _onStarted(ScannerStarted event, Emitter<ScannerState> emit) async {
    final receipt = await _repository.scanReceipt();
    final lookup = await _repository.lookupItem();
    emit(state.copyWith(receiptPreview: receipt, lookupResult: lookup));
  }

  void _onModeChanged(ScannerModeChanged event, Emitter<ScannerState> emit) {
    emit(state.copyWith(isLookupMode: event.isLookupMode));
  }

  void _onReceiptScanned(ScannerReceiptScanned event, Emitter<ScannerState> emit) {
    final receipt = state.receiptPreview;
    if (receipt == null) return;
    emit(state.copyWith(status: ScannerStatus.receiptScanned, scannedReceipt: receipt));
  }

  void _onReceiptHandled(ScannerReceiptHandled event, Emitter<ScannerState> emit) {
    emit(state.copyWith(status: ScannerStatus.ready, clearScannedReceipt: true));
  }
}
