import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../data/repositories/agent_repository.dart';
import '../../../data/services/speech_service.dart';
import '../../../domain/models/agent_context.dart';
import '../../../domain/models/chat_message.dart';

part 'ai_agent_event.dart';
part 'ai_agent_state.dart';

class AiAgentBloc extends Bloc<AiAgentEvent, AiAgentState> {
  final AgentRepository _repository;
  final SpeechService _speechService;
  int _idSeed = 0;

  AiAgentBloc({
    required this._repository,
    required this._speechService,
  }) : super(const AiAgentState()) {
    on<AiAgentStarted>(_onStarted);
    on<AiAgentMessageSent>(_onMessageSent);
    on<AiAgentVoiceInputRequested>(_onVoiceInputRequested);
  }

  String _newId() => '${DateTime.now().microsecondsSinceEpoch}-${_idSeed++}';

  Future<void> _onStarted(AiAgentStarted event, Emitter<AiAgentState> emit) async {
    final welcome = await _repository.getWelcomeMessage();
    final prompts = await _repository.getQuickPrompts();
    emit(state.copyWith(
      status: AiAgentStatus.ready,
      quickPrompts: prompts,
      messages: [ChatMessage(id: _newId(), text: welcome, isUser: false)],
    ));
  }

  Future<void> _onMessageSent(AiAgentMessageSent event, Emitter<AiAgentState> emit) async {
    final text = event.text.trim();
    if (text.isEmpty || state.isReplying) return;

    emit(state.copyWith(
      messages: [...state.messages, ChatMessage(id: _newId(), text: text, isUser: true)],
      isReplying: true,
    ));
    final reply = await _repository.replyTo(text, event.context);
    emit(state.copyWith(
      messages: [...state.messages, ChatMessage(id: _newId(), text: reply, isUser: false)],
      isReplying: false,
    ));
  }

  Future<void> _onVoiceInputRequested(
    AiAgentVoiceInputRequested event,
    Emitter<AiAgentState> emit,
  ) async {
    if (state.isListening || state.isReplying) return;
    emit(state.copyWith(isListening: true));
    final transcript = await _speechService.listenOnce();
    emit(state.copyWith(isListening: false));
    add(AiAgentMessageSent(transcript, event.context));
  }
}
