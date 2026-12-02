part of 'ai_agent_bloc.dart';

abstract class AiAgentEvent extends Equatable {
  const AiAgentEvent();

  @override
  List<Object?> get props => [];
}

/// Show the welcome message and load the quick prompt chips.
class AiAgentStarted extends AiAgentEvent {
  const AiAgentStarted();
}

/// Send a text message. [context] is a snapshot of the user's budget and prices.
class AiAgentMessageSent extends AiAgentEvent {
  final String text;
  final AgentContext context;

  const AiAgentMessageSent(this.text, this.context);

  @override
  List<Object?> get props => [text, context];
}

/// Listen to the user's voice, then send what was said.
class AiAgentVoiceInputRequested extends AiAgentEvent {
  final AgentContext context;

  const AiAgentVoiceInputRequested(this.context);

  @override
  List<Object?> get props => [context];
}
