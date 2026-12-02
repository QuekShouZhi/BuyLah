import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../ai_agent/widgets/ai_agent_screen.dart';
import '../../core/themes/app_theme.dart';
import '../../dashboard/widgets/dashboard_screen.dart';
import '../../prices/widgets/prices_screen.dart';
import '../../scanner/bloc/scanner_bloc.dart';
import '../../scanner/widgets/scanner_screen.dart';
import '../../settings/bloc/settings_bloc.dart';
import '../../shopping_list/widgets/shopping_list_screen.dart';
import '../bloc/main_shell_bloc.dart';
import 'main_shell_app_bar.dart';
import 'main_shell_bottom_bar.dart';

class MainShellScreen extends StatelessWidget {
  const MainShellScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SettingsBloc, SettingsState>(
      builder: (context, settings) {
        return BlocBuilder<MainShellBloc, MainShellState>(
          builder: (context, shell) {
            return _MainShellLayout(
              settings: settings,
              currentTab: shell.currentTab,
            );
          },
        );
      },
    );
  }
}

class _MainShellLayout extends StatelessWidget {
  final SettingsState settings;
  final MainShellTab currentTab;

  const _MainShellLayout({
    required this.settings,
    required this.currentTab,
  });

  /// The centre camera button always opens the scanner in Scan Receipt mode.
  void _openScanner(BuildContext context) {
    context.read<ScannerBloc>().add(const ScannerModeChanged(ScannerMode.receipt));
    context.read<MainShellBloc>().add(const MainShellTabSelected(MainShellTab.scanner));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: MainShellAppBar(settings: settings),
      // Order must match the MainShellTab enum.
      body: IndexedStack(
        index: currentTab.index,
        children: const [
          DashboardScreen(),
          ShoppingListScreen(),
          ScannerScreen(),
          PricesScreen(),
          AiAgentScreen(),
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
      bottomNavigationBar: MainShellBottomBar(
        lang: settings.language,
        currentTab: currentTab,
      ),
    );
  }
}
