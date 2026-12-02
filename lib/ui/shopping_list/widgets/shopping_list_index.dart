import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../domain/models/app_language.dart';
import '../../../domain/models/shopping_list_note.dart';
import '../../core/localization/app_strings.dart';
import '../../core/themes/app_theme.dart';
import '../bloc/shopping_list_bloc.dart';
import 'new_note_sheet.dart';
import 'shopping_list_note_card.dart';

class ShoppingListIndex extends StatelessWidget {
  final AppLanguage lang;
  final List<ShoppingListNote> notes;

  const ShoppingListIndex({super.key, required this.lang, required this.notes});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 120),
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Text(
                AppStrings.t(lang, 'navNotes'),
                style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800),
              ),
            ),
            FilledButton(
              onPressed: () => showNewNoteSheet(context),
              style: FilledButton.styleFrom(
                backgroundColor: AppTheme.emerald600,
                minimumSize: const Size(48, 48),
              ),
              child: Text(AppStrings.t(lang, 'newNote')),
            ),
          ],
        ),
        const SizedBox(height: 12),
        for (final note in notes) ...[
          ShoppingListNoteCard(
            note: note,
            onTap: () => context.read<ShoppingListBloc>().add(ShoppingListNoteOpened(note.id)),
            onDelete: () => context.read<ShoppingListBloc>().add(ShoppingListNoteDeleted(note.id)),
          ),
          const SizedBox(height: 12),
        ],
      ],
    );
  }
}
