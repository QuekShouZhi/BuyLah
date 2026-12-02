import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/themes/app_theme.dart';
import '../../dashboard/bloc/dashboard_bloc.dart';
import '../../dashboard/widgets/manual_cash_sheet.dart';
import '../../main_shell/bloc/main_shell_bloc.dart';
import '../../settings/bloc/settings_bloc.dart';
import '../../shopping_list/bloc/shopping_list_bloc.dart';
import '../bloc/scanner_bloc.dart';
import 'scanner_view_finder.dart';

class ScannerScreen extends StatelessWidget {
  const ScannerScreen({super.key});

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
              return _ScannerLayout(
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

class _ScannerLayout extends StatelessWidget {
  final String currencySymbol;
  final ScannerState scanner;

  const _ScannerLayout({
    required this.currencySymbol,
    required this.scanner,
  });

  @override
  Widget build(BuildContext context) {
    final isLookupMode = scanner.isLookupMode;
    final receipt = scanner.receiptPreview;

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 100),
      children: [
        Container(
          padding: const EdgeInsets.all(6),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: const Color(0xFFF1F5F9)),
          ),
          child: Row(
            children: [
              Expanded(
                child: _modeButton(
                  label: '🧾 Scan Receipt',
                  active: !isLookupMode,
                  activeColor: AppTheme.emerald600,
                  onTap: () => context
                      .read<ScannerBloc>()
                      .add(const ScannerModeChanged(isLookupMode: false)),
                ),
              ),
              const SizedBox(width: 6),
              Expanded(
                child: _modeButton(
                  label: '🔍 AI Item Lookup',
                  active: isLookupMode,
                  activeColor: const Color(0xFF0F172A),
                  onTap: () => context
                      .read<ScannerBloc>()
                      .add(const ScannerModeChanged(isLookupMode: true)),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        ScannerViewFinder(
          isLookupMode: isLookupMode,
          currencySymbol: currencySymbol,
          receipt: receipt,
          lookupResult: scanner.lookupResult,
        ),
        const SizedBox(height: 16),
        if (!isLookupMode) ...[
          ElevatedButton.icon(
            onPressed: receipt == null
                ? null
                : () => context.read<ScannerBloc>().add(const ScannerReceiptScanned()),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.emerald600,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
            ),
            icon: const Icon(Icons.camera_alt_rounded),
            label: Text(
              receipt == null
                  ? 'Simulate Scan'
                  : 'Simulate Scan & Add $currencySymbol ${receipt.total.toStringAsFixed(2)}',
              style: const TextStyle(fontWeight: FontWeight.w800),
            ),
          ),
          const SizedBox(height: 10),
          OutlinedButton.icon(
            onPressed: () => showManualCashSheet(context, prefillStore: 'Pasar Pagi'),
            style: OutlinedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 14),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
            ),
            icon: const Icon(Icons.payments_rounded),
            label: const Text(
              'No receipt? Enter cash spending manually',
              style: TextStyle(fontWeight: FontWeight.w700),
            ),
          ),
        ] else if (scanner.lookupResult != null) ...[
          _lookupResultCard(context, scanner),
        ],
      ],
    );
  }

  Widget _lookupResultCard(BuildContext context, ScannerState scanner) {
    final result = scanner.lookupResult!;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(
                    color: const Color(0xFFEFF6FF),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Text(
                    'GOOGLE AI RESULT',
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w800,
                      color: Color(0xFF1D4ED8),
                    ),
                  ),
                ),
                TextButton(
                  onPressed: () {
                    context
                        .read<ShoppingListBloc>()
                        .add(ShoppingListItemAdded(result.listText, tag: 'AI'));
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Added ${result.shortName} to Buy List!')),
                    );
                  },
                  child: const Text('+ Add to List'),
                ),
              ],
            ),
            Text(
              result.title,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 6),
            Text(
              result.description,
              style: const TextStyle(fontSize: 13, color: AppTheme.textSecondary),
            ),
          ],
        ),
      ),
    );
  }

  Widget _modeButton({
    required String label,
    required bool active,
    required Color activeColor,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 11),
        decoration: BoxDecoration(
          color: active ? activeColor : Colors.transparent,
          borderRadius: BorderRadius.circular(14),
        ),
        alignment: Alignment.center,
        child: Text(
          label,
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w800,
            color: active ? Colors.white : AppTheme.textSecondary,
          ),
        ),
      ),
    );
  }
}
