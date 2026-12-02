import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../data/repositories/agent_repository.dart';
import '../../../data/repositories/grocery_repository.dart';
import '../../../data/services/speech_service.dart';
import '../../../domain/models/chat_message.dart';
import '../../../domain/models/item_lookup_result.dart';
import '../../../domain/models/receipt_scan.dart';

part 'scanner_event.dart';
part 'scanner_state.dart';

class ScannerBloc extends Bloc<ScannerEvent, ScannerState> {
  final GroceryRepository _groceryRepository;
  final AgentRepository _agentRepository;
  final SpeechService _speechService;
  int _idSeed = 0;

  ScannerBloc({
    required this._groceryRepository,
    required this._agentRepository,
    required this._speechService,
  }) : super(const ScannerState()) {
    on<ScannerStarted>(_onStarted);
    on<ScannerModeChanged>(_onModeChanged);
    on<ScannerReceiptScanned>(_onReceiptScanned);
    on<ScannerReceiptHandled>(_onReceiptHandled);
    on<ScannerItemScanned>(_onItemScanned);
    on<ScannerItemCleared>(_onItemCleared);
    on<ScannerQuestionSent>(_onQuestionSent);
    on<ScannerVoiceInputRequested>(_onVoiceInputRequested);
  }

  String _newId() => '${DateTime.now().microsecondsSinceEpoch}-${_idSeed++}';

  Future<void> _onStarted(ScannerStarted event, Emitter<ScannerState> emit) async {
    final receipt = await _groceryRepository.scanReceipt();
    final prompts = await _agentRepository.getItemQuestionPrompts();
    emit(state.copyWith(receiptPreview: receipt, questionPrompts: prompts));
  }

  void _onModeChanged(ScannerModeChanged event, Emitter<ScannerState> emit) {
    emit(state.copyWith(mode: event.mode));
  }

  void _onReceiptScanned(ScannerReceiptScanned event, Emitter<ScannerState> emit) {
    final receipt = state.receiptPreview;
    if (receipt == null) return;
    emit(state.copyWith(status: ScannerStatus.receiptScanned, scannedReceipt: receipt));
  }

  void _onReceiptHandled(ScannerReceiptHandled event, Emitter<ScannerState> emit) {
    emit(state.copyWith(status: ScannerStatus.ready, clearScannedReceipt: true));
  }

  /// Camera identified an item: load it and start a Q&A about it.
  Future<void> _onItemScanned(ScannerItemScanned event, Emitter<ScannerState> emit) async {
    final item = await _groceryRepository.lookupItem();
    emit(state.copyWith(
      scannedItem: item,
      questions: [
        ChatMessage(
          id: _newId(),
          text: 'I found ${item.shortName}. Ask me anything about it, by typing or by voice!',
          isUser: false,
        ),
      ],
    ));
  }

  void _onItemCleared(ScannerItemCleared event, Emitter<ScannerState> emit) {
    emit(state.copyWith(clearScannedItem: true, questions: const []));
  }

  Future<void> _onQuestionSent(ScannerQuestionSent event, Emitter<ScannerState> emit) async {
    final item = state.scannedItem;
    final text = event.text.trim();
    if (item == null || text.isEmpty || state.isAnswering) return;

    emit(state.copyWith(
      questions: [...state.questions, ChatMessage(id: _newId(), text: text, isUser: true)],
      isAnswering: true,
    ));
    final answer = await _agentRepository.answerItemQuestion(item, text);
    emit(state.copyWith(
      questions: [...state.questions, ChatMessage(id: _newId(), text: answer, isUser: false)],
      isAnswering: false,
    ));
  }

  Future<void> _onVoiceInputRequested(
    ScannerVoiceInputRequested event,
    Emitter<ScannerState> emit,
  ) async {
    if (state.scannedItem == null || state.isListening || state.isAnswering) return;
    emit(state.copyWith(isListening: true));
    final transcript = await _speechService.listenOnce();
    emit(state.copyWith(isListening: false));
    add(ScannerQuestionSent(transcript));
  }
}
