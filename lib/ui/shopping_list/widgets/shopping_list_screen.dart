import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../settings/bloc/settings_bloc.dart';
import '../bloc/shopping_list_bloc.dart';
import 'shopping_list_detail.dart';
import 'shopping_list_index.dart';

/// Shows the list of notes, or one note's checklist when a note is open.
class ShoppingListScreen extends StatelessWidget {
  const ShoppingListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SettingsBloc, SettingsState>(
      builder: (context, settings) {
        return BlocBuilder<ShoppingListBloc, ShoppingListState>(
          builder: (context, state) {
            if (state.status != ShoppingListStatus.loaded) {
              return const Center(child: CircularProgressIndicator());
            }
            final note = state.selectedNote;
            if (note != null) {
              return ShoppingListDetail(
                key: ValueKey(note.id),
                lang: settings.language,
                note: note,
                presets: state.quickAddPresets,
              );
            }
            return ShoppingListIndex(lang: settings.language, notes: state.notes);
          },
        );
      },
    );
  }
}
