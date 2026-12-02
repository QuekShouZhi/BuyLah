import '../../domain/models/agent_context.dart';
import '../../domain/models/item_lookup_result.dart';

/// The AI assistant: chat replies and answers about a scanned item.
abstract class AgentRepository {
  Future<String> getWelcomeMessage();

  /// Chips shown above the chat input (recipes, budget check, cheapest store).
  Future<List<String>> getQuickPrompts();

  /// Chips shown under a scanned item.
  Future<List<String>> getItemQuestionPrompts();

  Future<String> replyTo(String prompt, AgentContext context);

  Future<String> answerItemQuestion(ItemLookupResult item, String question);
}
