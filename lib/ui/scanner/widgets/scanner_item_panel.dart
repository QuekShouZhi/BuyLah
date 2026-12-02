import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/themes/app_theme.dart';
import '../../core/ui/chat_bubble.dart';
import '../../core/ui/chat_input_bar.dart';
import '../../shopping_list/bloc/shopping_list_bloc.dart';
import '../bloc/scanner_bloc.dart';

/// Identified item card plus a short Q&A (text or voice) about that item.
class ScannerItemPanel extends StatelessWidget {
  final ScannerState scanner;

  const ScannerItemPanel({super.key, required this.scanner});

  @override
  Widget build(BuildContext context) {
    final item = scanner.scannedItem;
    if (item == null) return const SizedBox.shrink();
    final bloc = context.read<ScannerBloc>();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        item.title,
                        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
                      ),
                    ),
                    TextButton(
                      onPressed: () {
                        context
                            .read<ShoppingListBloc>()
                            .add(ShoppingListItemAdded(item.listText, tag: 'AI'));
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('Added ${item.shortName} to Buy List!')),
                        );
                      },
                      child: const Text('+ Add to List'),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  item.description,
                  style: const TextStyle(fontSize: 14, color: AppTheme.textSecondary),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        for (final message in scanner.questions) ChatBubble(message: message),
        if (scanner.isAnswering)
          const Padding(
            padding: EdgeInsets.all(8),
            child: SizedBox(
              width: 20,
              height: 20,
              child: CircularProgressIndicator(strokeWidth: 2),
            ),
          ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          children: [
            for (final prompt in scanner.questionPrompts)
              ActionChip(
                label: Text(prompt),
                onPressed: scanner.isAnswering ? null : () => bloc.add(ScannerQuestionSent(prompt)),
              ),
          ],
        ),
        const SizedBox(height: 8),
        ChatInputBar(
          hintText: 'Ask about this item…',
          isListening: scanner.isListening,
          isBusy: scanner.isAnswering,
          onSend: (text) => bloc.add(ScannerQuestionSent(text)),
          onMicPressed: () => bloc.add(const ScannerVoiceInputRequested()),
        ),
        const SizedBox(height: 8),
        Align(
          alignment: Alignment.centerRight,
          child: TextButton(
            onPressed: () => bloc.add(const ScannerItemCleared()),
            child: const Text('Scan another item'),
          ),
        ),
      ],
    );
  }
}
