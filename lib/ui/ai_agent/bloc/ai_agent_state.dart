part of 'ai_agent_bloc.dart';

enum AiAgentStatus { initial, ready }

class AiAgentState extends Equatable {
  final AiAgentStatus status;
  final List<ChatMessage> messages;
  final List<String> quickPrompts;
  final bool isListening;
  final bool isReplying;

  const AiAgentState({
    this.status = AiAgentStatus.initial,
    this.messages = const [],
    this.quickPrompts = const [],
    this.isListening = false,
    this.isReplying = false,
  });

  AiAgentState copyWith({
    AiAgentStatus? status,
    List<ChatMessage>? messages,
    List<String>? quickPrompts,
    bool? isListening,
    bool? isReplying,
  }) {
    return AiAgentState(
      status: status ?? this.status,
      messages: messages ?? this.messages,
      quickPrompts: quickPrompts ?? this.quickPrompts,
      isListening: isListening ?? this.isListening,
      isReplying: isReplying ?? this.isReplying,
    );
  }

  @override
  List<Object?> get props => [status, messages, quickPrompts, isListening, isReplying];
}
