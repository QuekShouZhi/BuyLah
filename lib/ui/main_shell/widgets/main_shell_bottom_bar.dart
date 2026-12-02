import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../domain/models/app_language.dart';
import '../../core/localization/app_strings.dart';
import '../../core/themes/app_theme.dart';
import '../../scanner/bloc/scanner_bloc.dart';
import '../bloc/main_shell_bloc.dart';

class MainShellBottomBar extends StatelessWidget {
  final AppLanguage lang;
  final MainShellTab currentTab;

  const MainShellBottomBar({
    super.key,
    required this.lang,
    required this.currentTab,
  });

  void _selectTab(BuildContext context, MainShellTab tab) {
    context.read<MainShellBloc>().add(MainShellTabSelected(tab));
  }

  void _openAskAi(BuildContext context) {
    context.read<ScannerBloc>().add(const ScannerModeChanged(isLookupMode: true));
    _selectTab(context, MainShellTab.scanner);
  }

  @override
  Widget build(BuildContext context) {
    final isLookupMode = context.select((ScannerBloc bloc) => bloc.state.isLookupMode);

    return BottomAppBar(
      color: Colors.white,
      surfaceTintColor: Colors.transparent,
      elevation: 12,
      notchMargin: 8,
      shape: const CircularNotchedRectangle(),
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _navItem(
            icon: Icons.home_rounded,
            label: AppStrings.t(lang, 'navHome'),
            selected: currentTab == MainShellTab.dashboard,
            onTap: () => _selectTab(context, MainShellTab.dashboard),
          ),
          _navItem(
            icon: Icons.checklist_rounded,
            label: AppStrings.t(lang, 'navNotes'),
            selected: currentTab == MainShellTab.shoppingList,
            onTap: () => _selectTab(context, MainShellTab.shoppingList),
          ),
          const SizedBox(width: 48), // Space for the centre camera FAB
          _navItem(
            icon: Icons.grid_view_rounded,
            label: AppStrings.t(lang, 'navCategories'),
            selected: currentTab == MainShellTab.itemCategory,
            onTap: () => _selectTab(context, MainShellTab.itemCategory),
          ),
          _navItem(
            icon: Icons.auto_awesome_rounded,
            label: AppStrings.t(lang, 'navAskAi'),
            selected: currentTab == MainShellTab.scanner && isLookupMode,
            onTap: () => _openAskAi(context),
          ),
        ],
      ),
    );
  }

  Widget _navItem({
    required IconData icon,
    required String label,
    required bool selected,
    required VoidCallback onTap,
  }) {
    final color = selected ? AppTheme.emerald600 : const Color(0xFF94A3B8);
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: color, size: 24),
            const SizedBox(height: 2),
            Text(
              label,
              style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: color),
            ),
          ],
        ),
      ),
    );
  }
}
