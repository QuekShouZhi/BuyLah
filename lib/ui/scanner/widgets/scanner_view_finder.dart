import 'package:material_ui/material_ui.dart';

import '../../../domain/models/item_lookup_result.dart';
import '../../../domain/models/receipt_scan.dart';
import '../bloc/scanner_bloc.dart';

class ScannerViewFinder extends StatelessWidget {
  final ScannerMode mode;
  final String currencySymbol;
  final ReceiptScan? receipt;
  final ItemLookupResult? scannedItem;

  const ScannerViewFinder({
    super.key,
    required this.mode,
    required this.currencySymbol,
    required this.receipt,
    required this.scannedItem,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 250,
      decoration: BoxDecoration(
        color: const Color(0xFF0F172A),
        borderRadius: BorderRadius.circular(28),
      ),
      alignment: Alignment.center,
      child: mode == ScannerMode.item ? _buildItemPreview() : _buildReceiptPreview(),
    );
  }

  Widget _buildReceiptPreview() {
    final scan = receipt;
    if (scan == null) return const CircularProgressIndicator();

    return Container(
      width: 200,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            scan.storeName.toUpperCase(),
            style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 11),
          ),
          const Divider(),
          for (final line in scan.lines)
            _receiptLine(line.name, '$currencySymbol ${line.amount.toStringAsFixed(2)}'),
          const Divider(),
          _receiptLine('TOTAL', '$currencySymbol ${scan.total.toStringAsFixed(2)}', bold: true),
        ],
      ),
    );
  }

  Widget _buildItemPreview() {
    final result = scannedItem;
    if (result == null) {
      return const Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.center_focus_strong_rounded, color: Color(0xFF6EE7B7), size: 64),
          SizedBox(height: 8),
          Text(
            'Point at an item and tap Scan',
            style: TextStyle(color: Color(0xFF6EE7B7), fontWeight: FontWeight.w700),
          ),
        ],
      );
    }

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 96,
          height: 96,
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(24),
          ),
          alignment: Alignment.center,
          child: Text(result.icon, style: const TextStyle(fontSize: 48)),
        ),
        const SizedBox(height: 10),
        Text(
          'Detected: ${result.shortName}',
          style: const TextStyle(
            color: Color(0xFF6EE7B7),
            fontWeight: FontWeight.w700,
            fontSize: 12,
          ),
        ),
      ],
    );
  }

  Widget _receiptLine(String name, String price, {bool bold = false}) {
    final style = TextStyle(
      fontSize: bold ? 11 : 10,
      fontWeight: bold ? FontWeight.w800 : FontWeight.w500,
    );
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 1.5),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [Text(name, style: style), Text(price, style: style)],
      ),
    );
  }
}
