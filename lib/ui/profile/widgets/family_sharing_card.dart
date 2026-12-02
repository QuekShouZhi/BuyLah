import 'package:material_ui/material_ui.dart';

import '../../../domain/models/app_language.dart';
import '../../../domain/models/family_group.dart';
import '../../core/localization/app_strings.dart';
import '../../core/themes/app_theme.dart';

class FamilySharingCard extends StatelessWidget {
  final AppLanguage lang;
  final FamilyGroup? family;

  const FamilySharingCard({super.key, required this.lang, required this.family});

  static const _avatarColors = [AppTheme.emerald600, AppTheme.amber500, AppTheme.sky600];

  @override
  Widget build(BuildContext context) {
    final members = family?.members ?? const [];
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Text('👪', style: TextStyle(fontSize: 22)),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    AppStrings.t(lang, 'familySharing'),
                    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppTheme.emerald50,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    '${members.length} ${AppStrings.t(lang, 'members')}',
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w800,
                      color: AppTheme.emerald700,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              AppStrings.t(lang, 'familySharingSub'),
              style: const TextStyle(fontSize: 14, color: AppTheme.textSecondary),
            ),
            const SizedBox(height: 14),
            Row(
              children: [
                // Overlapping member avatars.
                SizedBox(
                  width: members.isEmpty ? 0 : 40.0 + (members.length - 1) * 28,
                  height: 44,
                  child: Stack(
                    children: [
                      for (var i = 0; i < members.length; i++)
                        Positioned(
                          left: i * 28.0,
                          child: Container(
                            width: 44,
                            height: 44,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color: _avatarColors[i % _avatarColors.length],
                              shape: BoxShape.circle,
                              border: Border.all(color: Colors.white, width: 2),
                            ),
                            child: Text(
                              members[i].name.isEmpty ? '?' : members[i].name[0].toUpperCase(),
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 14,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
                const Spacer(),
                FilledButton(
                  onPressed: () {},
                  style: FilledButton.styleFrom(
                    backgroundColor: const Color(0xFFF1F5F9),
                    foregroundColor: AppTheme.textPrimary,
                    minimumSize: const Size(48, 48),
                  ),
                  child: Text(
                    AppStrings.t(lang, 'inviteFamily'),
                    style: const TextStyle(fontWeight: FontWeight.w800),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
