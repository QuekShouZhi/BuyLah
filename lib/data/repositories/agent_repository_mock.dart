import '../../domain/models/agent_context.dart';
import '../../domain/models/item_lookup_result.dart';
import '../../domain/models/product_price_trend.dart';
import 'agent_repository.dart';

/// Rule-based stand-in for the Gemini-powered agent. It already uses the real
/// budget and price data passed in [AgentContext], so replies are personal.
class AgentRepositoryMock implements AgentRepository {
  const AgentRepositoryMock();

  @override
  Future<String> getWelcomeMessage() async =>
      "Hi! I'm your BuyLah assistant. Ask me about recipes, your budget, "
      'or where to buy things cheapest.';

  @override
  Future<List<String>> getQuickPrompts() async =>
      const ['🍲 Recipe ideas', '💰 Budget check', '🏪 Cheapest store'];

  @override
  Future<List<String>> getItemQuestionPrompts() async =>
      const ['How do I cook it?', 'How do I store it?', 'What can I substitute?'];

  @override
  Future<String> replyTo(String prompt, AgentContext context) async {
    await Future<void>.delayed(const Duration(milliseconds: 600));
    final q = prompt.toLowerCase();
    final sym = context.currencySymbol;
    final matched = _matchProduct(q, context.products);

    if (q.contains('cheap') || q.contains('store')) {
      if (matched != null) {
        final best = matched.cheapestStore;
        if (best != null) {
          return '${matched.name} (${matched.unit}) is cheapest at ${best.storeName}: '
              '$sym ${best.price.toStringAsFixed(2)}.';
        }
      }
      final wins = <String, int>{};
      for (final p in context.products) {
        final best = p.cheapestStore;
        if (best != null) wins[best.storeName] = (wins[best.storeName] ?? 0) + 1;
      }
      if (wins.isEmpty) return "I don't have enough price data yet. Scan a few receipts first!";
      final top = wins.entries.reduce((a, b) => a.value >= b.value ? a : b);
      return '${top.key} is the cheapest for ${top.value} of your '
          '${context.products.length} tracked products right now.';
    }

    if (q.contains('budget') || q.contains('spent') || q.contains('spend')) {
      final left = context.monthlyBudget - context.totalSpent;
      final pct = context.monthlyBudget <= 0
          ? 0
          : (context.totalSpent / context.monthlyBudget * 100).round();
      final top = context.topCategoryName == null
          ? ''
          : ' Your biggest category is ${context.topCategoryName}.';
      final spent = '$sym ${context.totalSpent.toStringAsFixed(2)}';
      final budget = '$sym ${context.monthlyBudget.toStringAsFixed(2)}';
      if (left >= 0) {
        return "You've spent $spent of your $budget budget ($pct%). "
            '$sym ${left.toStringAsFixed(2)} left this month.$top';
      }
      return "You're over budget: $spent spent against a $budget limit.$top";
    }

    if (matched != null) {
      final change = matched.changePercent;
      final direction = matched.isUp ? 'up' : (matched.isDown ? 'down' : 'flat');
      return '${matched.name} is $direction ${change.abs().toStringAsFixed(1)}% '
          '($sym ${matched.previousPrice.toStringAsFixed(2)} → '
          '$sym ${matched.currentPrice.toStringAsFixed(2)}).';
    }

    if (q.contains('price') || q.contains('inflation') || q.contains('rise')) {
      ProductPriceTrend? riser;
      for (final p in context.products) {
        if (riser == null || p.changePercent > riser.changePercent) riser = p;
      }
      if (riser == null) return 'No price data yet.';
      return 'Biggest price rise: ${riser.name}, up '
          '${riser.changePercent.toStringAsFixed(1)}% since last month.';
    }

    if (q.contains('recipe') || q.contains('cook') || q.contains('dinner') || q.contains('eat')) {
      return 'Try a quick stir-fried Kai Lan with garlic, plus steamed chicken '
          'with ginger and rice. Cheap, filling and ready in 25 minutes.';
    }

    return 'I can help with recipes, your budget, or the cheapest store for an '
        'item. Try one of the quick prompts below!';
  }

  @override
  Future<String> answerItemQuestion(ItemLookupResult item, String question) async {
    await Future<void>.delayed(const Duration(milliseconds: 500));
    final q = question.toLowerCase();
    final name = item.shortName;

    if (q.contains('cook') || q.contains('use') || q.contains('recipe')) {
      return 'Tear the leaves and add $name near the end of cooking so the '
          'aroma stays fresh. Great in laksa, asam pedas and fish soups.';
    }
    if (q.contains('store') || q.contains('keep') || q.contains('fresh')) {
      return 'Wrap $name in a damp paper towel and keep it in the fridge '
          'crisper. It stays fresh for about a week.';
    }
    if (q.contains('substitute') || q.contains('replace')) {
      return 'Fresh mint with a little coriander is the closest substitute for '
          '$name, though the peppery citrus note will be milder.';
    }
    return 'Good question about $name! Try asking how to cook it, store it, '
        'or what to use instead.';
  }

  /// Finds a tracked product mentioned in the question (e.g. "eggs").
  ProductPriceTrend? _matchProduct(String query, List<ProductPriceTrend> products) {
    final words = query.split(RegExp(r'[^a-z]+')).where((w) => w.length >= 3).toList();
    for (final product in products) {
      final name = product.name.toLowerCase();
      if (words.any((word) => name.contains(word))) return product;
    }
    return null;
  }
}
