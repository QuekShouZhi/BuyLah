import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../domain/models/agent_context.dart';
import '../../../domain/models/app_language.dart';
import '../../core/localization/app_strings.dart';
import '../../core/themes/app_theme.dart';
import '../../core/ui/chat_bubble.dart';
import '../../core/ui/chat_input_bar.dart';
import '../../dashboard/bloc/dashboard_bloc.dart';
import '../../prices/bloc/prices_bloc.dart';
import '../../settings/bloc/settings_bloc.dart';
import '../bloc/ai_agent_bloc.dart';

/// Conversational agent that answers using the user's budget and price data.
class AiAgentScreen extends StatelessWidget {
  const AiAgentScreen({super.key});

  /// Snapshot of the user's data, taken at send time.
  AgentContext _buildContext(BuildContext context) {
    final settings = context.read<SettingsBloc>().state;
    final budget = context.read<DashboardBloc>().state;
    final prices = context.read<PricesBloc>().state;

    String? topCategory;
    double topAmount = 0;
    for (final category in budget.categories) {
      if (category.amount > topAmount) {
        topAmount = category.amount;
        topCategory = category.nameFor(settings.language);
      }
    }
    return AgentContext(
      currencySymbol: settings.currencySymbol,
      monthlyBudget: budget.monthlyBudget,
      totalSpent: budget.totalSpent,
      topCategoryName: topCategory,
      products: prices.products,
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SettingsBloc, SettingsState>(
      builder: (context, settings) {
        return BlocBuilder<AiAgentBloc, AiAgentState>(
          builder: (context, agent) {
            return _AiAgentLayout(
              lang: settings.language,
              agent: agent,
              onSend: (text) => context
                  .read<AiAgentBloc>()
                  .add(AiAgentMessageSent(text, _buildContext(context))),
              onMic: () => context
                  .read<AiAgentBloc>()
                  .add(AiAgentVoiceInputRequested(_buildContext(context))),
            );
          },
        );
      },
    );
  }
}

class _AiAgentLayout extends StatefulWidget {
  final AppLanguage lang;
  final AiAgentState agent;
  final ValueChanged<String> onSend;
  final VoidCallback onMic;

  const _AiAgentLayout({
    required this.lang,
    required this.agent,
    required this.onSend,
    required this.onMic,
  });

  @override
  State<_AiAgentLayout> createState() => _AiAgentLayoutState();
}

class _AiAgentLayoutState extends State<_AiAgentLayout> {
  final _scrollController = ScrollController();

  @override
  void didUpdateWidget(covariant _AiAgentLayout oldWidget) {
    super.didUpdateWidget(oldWidget);
    final changed = oldWidget.agent.messages.length != widget.agent.messages.length ||
        oldWidget.agent.isReplying != widget.agent.isReplying;
    if (changed) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!_scrollController.hasClients) return;
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeOut,
        );
      });
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final agent = widget.agent;
    return Column(
      children: [
        Expanded(
          child: ListView(
            controller: _scrollController,
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
            children: [
              Text(
                AppStrings.t(widget.lang, 'askAiTitle'),
                style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800),
              ),
              const SizedBox(height: 8),
              for (final message in agent.messages) ChatBubble(message: message),
              if (agent.isReplying)
                const Padding(
                  padding: EdgeInsets.all(8),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    ),
                  ),
                ),
            ],
          ),
        ),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            children: [
              for (final prompt in agent.quickPrompts)
                Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: ActionChip(
                    label: Text(prompt),
                    backgroundColor: AppTheme.emerald50,
                    onPressed: agent.isReplying ? null : () => widget.onSend(prompt),
                  ),
                ),
            ],
          ),
        ),
        // Bottom padding keeps the input clear of the centre camera button.
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
          child: ChatInputBar(
            hintText: AppStrings.t(widget.lang, 'askAiHint'),
            isListening: agent.isListening,
            isBusy: agent.isReplying,
            onSend: widget.onSend,
            onMicPressed: widget.onMic,
          ),
        ),
      ],
    );
  }
}
