import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../domain/models/app_language.dart';
import '../../core/localization/app_strings.dart';
import '../../core/themes/app_theme.dart';
import '../../settings/bloc/settings_bloc.dart';

class MainShellAppBar extends StatelessWidget implements PreferredSizeWidget {
  final SettingsState settings;

  const MainShellAppBar({super.key, required this.settings});

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight + 1);

  @override
  Widget build(BuildContext context) {
    final lang = settings.language;

    return AppBar(
      backgroundColor: Colors.white,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      titleSpacing: 16,
      title: Row(
        children: [
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [AppTheme.emerald500, AppTheme.teal600],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(Icons.shopping_cart_rounded, color: Colors.white, size: 20),
          ),
          const SizedBox(width: 10),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                AppStrings.t(lang, 'greeting'),
                style: const TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w500,
                  color: AppTheme.textSecondary,
                ),
              ),
              const Text(
                'BuyLah',
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w800,
                  color: AppTheme.textPrimary,
                  height: 1.1,
                ),
              ),
            ],
          ),
        ],
      ),
      actions: [
        // Currency toggle (MYR / SGD)
        GestureDetector(
          onTap: () => context.read<SettingsBloc>().add(const SettingsCurrencyToggled()),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
            decoration: BoxDecoration(
              color: AppTheme.emerald50,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppTheme.emerald200),
            ),
            child: Text(
              settings.currencySymbol,
              style: const TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w800,
                color: AppTheme.emerald700,
              ),
            ),
          ),
        ),
        const SizedBox(width: 6),
        // Large Text Mode toggle
        IconButton(
          tooltip: 'Large Text Mode',
          onPressed: () => context.read<SettingsBloc>().add(const SettingsLargeTextToggled()),
          icon: Container(
            padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 4),
            decoration: BoxDecoration(
              color: settings.isLargeText ? AppTheme.emerald600 : const Color(0xFFF1F5F9),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Text(
              'Aa',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w800,
                color: settings.isLargeText ? Colors.white : const Color(0xFF334155),
              ),
            ),
          ),
        ),
        // Trilingual switcher (EN | 中 | BM)
        Container(
          margin: const EdgeInsets.only(right: 12),
          padding: const EdgeInsets.all(3),
          decoration: BoxDecoration(
            color: const Color(0xFFF1F5F9),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              _languagePill(context, 'EN', AppLanguage.en, lang),
              _languagePill(context, '中', AppLanguage.zh, lang),
              _languagePill(context, 'BM', AppLanguage.ms, lang),
            ],
          ),
        ),
      ],
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(1),
        child: Container(color: const Color(0xFFF1F5F9), height: 1),
      ),
    );
  }

  Widget _languagePill(
    BuildContext context,
    String label,
    AppLanguage value,
    AppLanguage active,
  ) {
    final isSelected = value == active;
    return GestureDetector(
      onTap: () => context.read<SettingsBloc>().add(SettingsLanguageChanged(value)),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        decoration: BoxDecoration(
          color: isSelected ? Colors.white : Colors.transparent,
          borderRadius: BorderRadius.circular(16),
          boxShadow: isSelected
              ? [BoxShadow(color: Colors.black.withValues(alpha: 0.06), blurRadius: 4)]
              : null,
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w800,
            color: isSelected ? AppTheme.emerald700 : AppTheme.textSecondary,
          ),
        ),
      ),
    );
  }
}
