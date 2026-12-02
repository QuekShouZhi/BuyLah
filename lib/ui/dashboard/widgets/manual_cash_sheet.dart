import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/localization/app_strings.dart';
import '../../core/themes/app_theme.dart';
import '../../settings/bloc/settings_bloc.dart';
import '../bloc/dashboard_bloc.dart';

void showManualCashSheet(BuildContext context, {String prefillStore = ''}) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.white,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
    ),
    builder: (_) => ManualCashSheet(prefillStore: prefillStore),
  );
}

class ManualCashSheet extends StatefulWidget {
  final String prefillStore;
  const ManualCashSheet({super.key, required this.prefillStore});

  @override
  State<ManualCashSheet> createState() => _ManualCashSheetState();
}

class _ManualCashSheetState extends State<ManualCashSheet> {
  final _amountCtrl = TextEditingController();
  late final TextEditingController _descCtrl;
  String? _selectedCatId; // null = first category

  @override
  void initState() {
    super.initState();
    _descCtrl = TextEditingController(text: widget.prefillStore);
  }

  @override
  void dispose() {
    _amountCtrl.dispose();
    _descCtrl.dispose();
    super.dispose();
  }

  void _addQuickAmount(double delta) {
    final current = double.tryParse(_amountCtrl.text) ?? 0.0;
    _amountCtrl.text = (current + delta).toStringAsFixed(2);
  }

  void _save() {
    final amount = double.tryParse(_amountCtrl.text);
    if (amount == null || amount <= 0) return;

    final categories = context.read<DashboardBloc>().state.categories;
    final categoryId =
        _selectedCatId ?? (categories.isEmpty ? null : categories.first.id);
    if (categoryId == null) return;

    context.read<DashboardBloc>().add(
      DashboardManualSpendingAdded(
        amount: amount,
        description: _descCtrl.text.trim(),
        categoryId: categoryId,
      ),
    );
    Navigator.of(context).pop();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Logged ${amount.toStringAsFixed(2)} to monthly budget!')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final settings = context.watch<SettingsBloc>().state;
    final budget = context.watch<DashboardBloc>().state;
    final lang = settings.language;
    final sym = settings.currencySymbol;
    final selectedCatId =
        _selectedCatId ?? (budget.categories.isEmpty ? null : budget.categories.first.id);

    return Padding(
      padding: EdgeInsets.fromLTRB(
        20,
        16,
        20,
        MediaQuery.of(context).viewInsets.bottom + 24,
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 42,
                height: 5,
                decoration: BoxDecoration(
                  color: const Color(0xFFE2E8F0),
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
            ),
            const SizedBox(height: 14),
            Text(
              AppStrings.t(lang, 'manualSpendTitle'),
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
            ),
            Text(
              AppStrings.t(lang, 'manualSpendSub'),
              style: const TextStyle(fontSize: 12, color: AppTheme.textSecondary),
            ),
            const SizedBox(height: 14),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: AppTheme.emerald50,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: AppTheme.emerald200),
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      Text(
                        sym,
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.w800,
                          color: AppTheme.emerald700,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: TextField(
                          controller: _amountCtrl,
                          keyboardType: const TextInputType.numberWithOptions(decimal: true),
                          style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w800),
                          decoration: const InputDecoration(
                            hintText: '0.00',
                            border: InputBorder.none,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [5.0, 10.0, 20.0, 50.0].map((val) {
                      return Expanded(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 3),
                          child: OutlinedButton(
                            onPressed: () => _addQuickAmount(val),
                            style: OutlinedButton.styleFrom(
                              backgroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(vertical: 8),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            child: Text(
                              '+$sym${val.toInt()}',
                              style: const TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w800,
                                color: AppTheme.emerald700,
                              ),
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),
            TextField(
              controller: _descCtrl,
              decoration: InputDecoration(
                labelText: 'Shop / What did you buy?',
                hintText: 'e.g. Pasar Pagi vegetables, Kedai Runcit...',
                filled: true,
                fillColor: const Color(0xFFF8FAFC),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
              ),
            ),
            const SizedBox(height: 14),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: budget.categories.map((cat) {
                final selected = selectedCatId == cat.id;
                return ChoiceChip(
                  label: Text('${cat.icon} ${cat.nameFor(lang)}'),
                  selected: selected,
                  selectedColor: AppTheme.emerald100,
                  onSelected: (_) => setState(() => _selectedCatId = cat.id),
                );
              }).toList(),
            ),
            const SizedBox(height: 18),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _save,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.emerald600,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
                ),
                child: Text(
                  AppStrings.t(lang, 'saveBudget'),
                  style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w800),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
