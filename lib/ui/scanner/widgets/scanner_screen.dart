import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../domain/models/app_language.dart';
import '../../core/localization/app_strings.dart';
import '../../core/themes/app_theme.dart';
import '../../dashboard/bloc/dashboard_bloc.dart';
import '../../dashboard/widgets/manual_cash_sheet.dart';
import '../../main_shell/bloc/main_shell_bloc.dart';
import '../../settings/bloc/settings_bloc.dart';
import '../bloc/scanner_bloc.dart';
import 'scanner_item_panel.dart';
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
                lang: settings.language,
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
  final AppLanguage lang;
  final String currencySymbol;
  final ScannerState scanner;

  const _ScannerLayout({
    required this.lang,
    required this.currencySymbol,
    required this.scanner,
  });

  @override
  Widget build(BuildContext context) {
    final isItemMode = scanner.mode == ScannerMode.item;
    final receipt = scanner.receiptPreview;
    final bloc = context.read<ScannerBloc>();

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 120),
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
                  label: '🧾 ${AppStrings.t(lang, 'scanReceipt')}',
                  active: !isItemMode,
                  activeColor: AppTheme.emerald600,
                  onTap: () => bloc.add(const ScannerModeChanged(ScannerMode.receipt)),
                ),
              ),
              const SizedBox(width: 6),
              Expanded(
                child: _modeButton(
                  label: '🔍 ${AppStrings.t(lang, 'scanItem')}',
                  active: isItemMode,
                  activeColor: const Color(0xFF0F172A),
                  onTap: () => bloc.add(const ScannerModeChanged(ScannerMode.item)),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        ScannerViewFinder(
          mode: scanner.mode,
          currencySymbol: currencySymbol,
          receipt: receipt,
          scannedItem: scanner.scannedItem,
        ),
        const SizedBox(height: 16),
        if (!isItemMode) ...[
          ElevatedButton.icon(
            onPressed: receipt == null ? null : () => bloc.add(const ScannerReceiptScanned()),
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
        ] else if (scanner.scannedItem == null) ...[
          ElevatedButton.icon(
            onPressed: () => bloc.add(const ScannerItemScanned()),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF0F172A),
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
            ),
            icon: const Icon(Icons.center_focus_strong_rounded),
            label: Text(
              AppStrings.t(lang, 'scanItem'),
              style: const TextStyle(fontWeight: FontWeight.w800),
            ),
          ),
        ] else
          ScannerItemPanel(scanner: scanner),
      ],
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
        padding: const EdgeInsets.symmetric(vertical: 13),
        decoration: BoxDecoration(
          color: active ? activeColor : Colors.transparent,
          borderRadius: BorderRadius.circular(14),
        ),
        alignment: Alignment.center,
        child: Text(
          label,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w800,
            color: active ? Colors.white : AppTheme.textSecondary,
          ),
        ),
      ),
    );
  }
}
