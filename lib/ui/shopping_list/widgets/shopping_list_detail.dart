import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../domain/models/app_language.dart';
import '../../../domain/models/shopping_list_note.dart';
import '../../core/themes/app_theme.dart';
import '../bloc/shopping_list_bloc.dart';

/// Checklist for one note.
class ShoppingListDetail extends StatefulWidget {
  final AppLanguage lang;
  final ShoppingListNote note;
  final List<String> presets;

  const ShoppingListDetail({
    super.key,
    required this.lang,
    required this.note,
    required this.presets,
  });

  @override
  State<ShoppingListDetail> createState() => _ShoppingListDetailState();
}

class _ShoppingListDetailState extends State<ShoppingListDetail> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _add(String text, {String tag = 'Note'}) {
    final value = text.trim();
    if (value.isEmpty) return;
    context
        .read<ShoppingListBloc>()
        .add(ShoppingListItemAdded(value, tag: tag, noteId: widget.note.id));
    _controller.clear();
  }

  @override
  Widget build(BuildContext context) {
    final note = widget.note;
    final bloc = context.read<ShoppingListBloc>();

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 120),
      children: [
        Row(
          children: [
            IconButton(
              tooltip: 'Back',
              onPressed: () => bloc.add(const ShoppingListNoteClosed()),
              icon: const Icon(Icons.arrow_back_rounded),
            ),
            Expanded(
              child: Text(
                note.title,
                style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800),
              ),
            ),
            Text(
              '${note.boughtCount}/${note.totalCount}',
              style: const TextStyle(fontWeight: FontWeight.w800, color: AppTheme.emerald700),
            ),
          ],
        ),
        const SizedBox(height: 8),
        TextField(
          controller: _controller,
          onSubmitted: _add,
          decoration: InputDecoration(
            hintText: 'Add item…',
            filled: true,
            fillColor: Colors.white,
            suffixIcon: IconButton(
              tooltip: 'Add',
              onPressed: () => _add(_controller.text),
              icon: const Icon(Icons.add_circle_rounded, color: AppTheme.emerald600),
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(20),
              borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
            ),
          ),
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          children: [
            for (final preset in widget.presets)
              ActionChip(
                label: Text(preset),
                onPressed: () => _add(preset, tag: 'Quick'),
              ),
          ],
        ),
        const SizedBox(height: 8),
        Card(
          child: Column(
            children: [
              for (final item in note.items)
                CheckboxListTile(
                  value: item.isDone,
                  activeColor: AppTheme.emerald600,
                  controlAffinity: ListTileControlAffinity.leading,
                  onChanged: (_) => bloc.add(ShoppingListItemToggled(item.id)),
                  title: Text(
                    item.text,
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      decoration: item.isDone ? TextDecoration.lineThrough : null,
                      color: item.isDone ? AppTheme.textSecondary : AppTheme.textPrimary,
                    ),
                  ),
                  secondary: IconButton(
                    tooltip: 'Remove',
                    onPressed: () => bloc.add(ShoppingListItemRemoved(item.id)),
                    icon: const Icon(Icons.close_rounded, size: 20),
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }
}
