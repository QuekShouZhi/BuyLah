import 'package:material_ui/material_ui.dart';

import '../../../domain/models/shopping_list_note.dart';
import '../../core/themes/app_theme.dart';

/// One note in the index: title, store, date and "x/y bought" progress.
class ShoppingListNoteCard extends StatelessWidget {
  final ShoppingListNote note;
  final VoidCallback onTap;
  final VoidCallback onDelete;

  const ShoppingListNoteCard({
    super.key,
    required this.note,
    required this.onTap,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final subtitle = [
      if (note.storeName.isNotEmpty) note.storeName,
      note.dateLabel,
    ].join(' · ');

    return Card(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(24),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          note.title,
                          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          subtitle,
                          style: const TextStyle(fontSize: 13, color: AppTheme.textSecondary),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    tooltip: 'Delete',
                    onPressed: onDelete,
                    icon: const Icon(Icons.delete_outline_rounded, color: AppTheme.textSecondary),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: LinearProgressIndicator(
                  value: note.progress,
                  minHeight: 8,
                  backgroundColor: AppTheme.emerald100,
                  valueColor: const AlwaysStoppedAnimation<Color>(AppTheme.emerald600),
                ),
              ),
              const SizedBox(height: 6),
              Text(
                '${note.boughtCount}/${note.totalCount} bought',
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: AppTheme.emerald700,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
