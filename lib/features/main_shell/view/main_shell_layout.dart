import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/app_theme.dart';
import '../../dashboard/view/dashboard_page.dart';
import '../../item_category/view/item_category_page.dart';
import '../../scanner/bloc/scanner_bloc.dart';
import '../../scanner/view/scanner_page.dart';
import '../../settings/bloc/settings_bloc.dart';
import '../../shopping_list/view/shopping_list_page.dart';
import '../bloc/main_shell_bloc.dart';
import 'widget/main_shell_app_bar_widget.dart';
import 'widget/main_shell_bottom_bar_widget.dart';

class MainShellLayout extends StatelessWidget {
  final SettingsState settings;
  final MainShellTab currentTab;

  const MainShellLayout({
    super.key,
    required this.settings,
    required this.currentTab,
  });

  void _openScanner(BuildContext context) {
    context.read<ScannerBloc>().add(const ScannerModeChanged(isLookupMode: false));
    context.read<MainShellBloc>().add(const MainShellTabSelected(MainShellTab.scanner));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: MainShellAppBarWidget(settings: settings),
      // Order must match the MainShellTab enum.
      body: IndexedStack(
        index: currentTab.index,
        children: const [
          DashboardPage(),
          ShoppingListPage(),
          ScannerPage(),
          ItemCategoryPage(),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _openScanner(context),
        backgroundColor: AppTheme.emerald600,
        elevation: 6,
        shape: const CircleBorder(),
        child: const Icon(Icons.camera_alt_rounded, color: Colors.white, size: 28),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: MainShellBottomBarWidget(
        lang: settings.language,
        currentTab: currentTab,
      ),
    );
  }
}
