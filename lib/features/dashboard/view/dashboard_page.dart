import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../main_shell/bloc/main_shell_bloc.dart';
import '../../scanner/bloc/scanner_bloc.dart';
import '../../settings/bloc/settings_bloc.dart';
import '../bloc/dashboard_bloc.dart';
import 'dashboard_layout.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  void _openScanner(BuildContext context, bool lookupMode) {
    context.read<ScannerBloc>().add(ScannerModeChanged(isLookupMode: lookupMode));
    context.read<MainShellBloc>().add(const MainShellTabSelected(MainShellTab.scanner));
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SettingsBloc, SettingsState>(
      builder: (context, settings) {
        return BlocBuilder<DashboardBloc, DashboardState>(
          builder: (context, budget) {
            return DashboardLayout(
              lang: settings.language,
              currencySymbol: settings.currencySymbol,
              budget: budget,
              onOpenScanner: (lookupMode) => _openScanner(context, lookupMode),
            );
          },
        );
      },
    );
  }
}
