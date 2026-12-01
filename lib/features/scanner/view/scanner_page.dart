import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../dashboard/bloc/dashboard_bloc.dart';
import '../../main_shell/bloc/main_shell_bloc.dart';
import '../../settings/bloc/settings_bloc.dart';
import '../bloc/scanner_bloc.dart';
import 'scanner_layout.dart';

class ScannerPage extends StatelessWidget {
  const ScannerPage({super.key});

  /// A scanned receipt is handed to the dashboard, then the user lands back on Home.
  void _onReceiptScanned(BuildContext context, ScannerState scanner) {
    final receipt = scanner.scannedReceipt;
    if (receipt == null) return;

    final symbol = context.read<SettingsBloc>().state.currencySymbol;
    context.read<DashboardBloc>().add(
          DashboardReceiptAdded(
            storeName: receipt.storeName,
            categoryBreakdown: receipt.categoryBreakdown,
          ),
        );
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Receipt added: $symbol ${receipt.total.toStringAsFixed(2)} categorized!'),
      ),
    );
    context.read<MainShellBloc>().add(const MainShellTabSelected(MainShellTab.dashboard));
    context.read<ScannerBloc>().add(const ScannerReceiptHandled());
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<ScannerBloc, ScannerState>(
      listenWhen: (previous, current) =>
          previous.status != current.status && current.status == ScannerStatus.receiptScanned,
      listener: _onReceiptScanned,
      child: BlocBuilder<SettingsBloc, SettingsState>(
        builder: (context, settings) {
          return BlocBuilder<ScannerBloc, ScannerState>(
            builder: (context, scanner) {
              return ScannerLayout(
                currencySymbol: settings.currencySymbol,
                scanner: scanner,
              );
            },
          );
        },
      ),
    );
  }
}
