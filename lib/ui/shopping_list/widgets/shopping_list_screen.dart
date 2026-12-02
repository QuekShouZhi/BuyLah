import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/localization/app_strings.dart';
import '../../core/themes/app_theme.dart';
import '../../settings/bloc/settings_bloc.dart';
import '../bloc/shopping_list_bloc.dart';
import 'geofence_card.dart';

class ShoppingListScreen extends StatelessWidget {
  const ShoppingListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SettingsBloc, SettingsState>(
      builder: (context, settings) {
        return BlocBuilder<ShoppingListBloc, ShoppingListState>(
          builder: (context, shoppingList) {
            return _ShoppingListLayout(
              settings: settings,
              shoppingList: shoppingList,
            );
          },
        );
      },
    );
  }
}

class _ShoppingListLayout extends StatefulWidget {
  final SettingsState settings;
  final ShoppingListState shoppingList;

  const _ShoppingListLayout({
    required this.settings,
    required this.shoppingList,
  });

  @override
  State<_ShoppingListLayout> createState() => _ShoppingListLayoutState();
}

class _ShoppingListLayoutState extends State<_ShoppingListLayout> {
  final _noteController = TextEditingController();

  @override
  void dispose() {
    _noteController.dispose();
    super.dispose();
  }

  void _submitNote() {
    final text = _noteController.text.trim();
    if (text.isEmpty) return;
    context.read<ShoppingListBloc>().add(ShoppingListItemAdded(text));
    _noteController.clear();
  }

  @override
  Widget build(BuildContext context) {
    final lang = widget.settings.language;
    final shoppingList = widget.shoppingList;

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 100),
      children: [
        GeofenceCard(settings: widget.settings),
        const SizedBox(height: 16),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  AppStrings.t(lang, 'addBeforeForget').toUpperCase(),
                  style: const TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w800,
                    color: AppTheme.textSecondary,
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _noteController,
                        onSubmitted: (_) => _submitNote(),
                        decoration: InputDecoration(
                          hintText: 'e.g. Fresh milk, pandan leaves...',
                          filled: true,
                          fillColor: const Color(0xFFF8FAFC),
                          contentPadding:
                          const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(16),
                            borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    IconButton.filled(
                      onPressed: _submitNote,
                      style: IconButton.styleFrom(
                        backgroundColor: AppTheme.emerald600,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                        padding: const EdgeInsets.all(12),
                      ),
                      icon: const Icon(Icons.add_rounded, color: Colors.white),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: shoppingList.quickAddPresets.map((preset) {
                    return ActionChip(
                      label: Text('+ $preset', style: const TextStyle(fontSize: 11)),
                      onPressed: () => context
                          .read<ShoppingListBloc>()
                          .add(ShoppingListItemAdded(preset, tag: 'Quick')),
                    );
                  }).toList(),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      AppStrings.t(lang, 'toBuyList'),
                      style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: AppTheme.emerald50,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        '${shoppingList.remainingCount} left',
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w800,
                          color: AppTheme.emerald700,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                ...shoppingList.items.map((item) {
                  return ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: Checkbox(
                      value: item.isDone,
                      activeColor: AppTheme.emerald600,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
                      onChanged: (_) =>
                          context.read<ShoppingListBloc>().add(ShoppingListItemToggled(item.id)),
                    ),
                    title: Text(
                      item.text,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        decoration: item.isDone ? TextDecoration.lineThrough : null,
                        color: item.isDone ? AppTheme.textSecondary : AppTheme.textPrimary,
                      ),
                    ),
                    trailing: IconButton(
                      icon: const Icon(Icons.close_rounded,
                          size: 18, color: Color(0xFF94A3B8)),
                      onPressed: () =>
                          context.read<ShoppingListBloc>().add(ShoppingListItemRemoved(item.id)),
                    ),
                  );
                }),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
