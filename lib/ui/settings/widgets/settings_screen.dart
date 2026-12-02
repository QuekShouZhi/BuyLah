import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../domain/models/app_language.dart';
import '../../../domain/models/currency_mode.dart';
import '../../core/localization/app_strings.dart';
import '../../core/themes/app_theme.dart';
import '../bloc/settings_bloc.dart';
import 'geofence_card.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SettingsBloc, SettingsState>(
      builder: (context, settings) => _SettingsLayout(settings: settings),
    );
  }
}

class _SettingsLayout extends StatelessWidget {
  final SettingsState settings;

  const _SettingsLayout({required this.settings});

  @override
  Widget build(BuildContext context) {
    final lang = settings.language;
    final bloc = context.read<SettingsBloc>();

    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        title: Text(
          AppStrings.t(lang, 'settings'),
          style: const TextStyle(fontWeight: FontWeight.w800),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 40),
        children: [
          _section(
            title: AppStrings.t(lang, 'language'),
            child: SegmentedButton<AppLanguage>(
              showSelectedIcon: false,
              segments: const [
                ButtonSegment(value: AppLanguage.en, label: Text('EN')),
                ButtonSegment(value: AppLanguage.zh, label: Text('中文')),
                ButtonSegment(value: AppLanguage.ms, label: Text('BM')),
              ],
              selected: {settings.language},
              onSelectionChanged: (selection) =>
                  bloc.add(SettingsLanguageChanged(selection.first)),
            ),
          ),
          const SizedBox(height: 16),
          Card(
            child: SwitchListTile.adaptive(
              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
              value: settings.isLargeText,
              activeTrackColor: AppTheme.emerald600,
              onChanged: (_) => bloc.add(const SettingsLargeTextToggled()),
              title: Text(
                'Aa  ${AppStrings.t(lang, 'largeText')}',
                style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w800),
              ),
              subtitle: Text(
                AppStrings.t(lang, 'largeTextSub'),
                style: const TextStyle(fontSize: 12, color: AppTheme.textSecondary),
              ),
            ),
          ),
          const SizedBox(height: 16),
          _section(
            title: AppStrings.t(lang, 'currency'),
            subtitle: settings.currencyMode == CurrencyMode.auto
                ? '${AppStrings.t(lang, 'currencyDetected')}: '
                    '${settings.detectedCountry.code} → ${settings.currencySymbol}'
                : null,
            child: SegmentedButton<CurrencyMode>(
              showSelectedIcon: false,
              segments: [
                ButtonSegment(
                  value: CurrencyMode.auto,
                  label: Text(AppStrings.t(lang, 'currencyAuto')),
                ),
                const ButtonSegment(value: CurrencyMode.myr, label: Text('MYR')),
                const ButtonSegment(value: CurrencyMode.sgd, label: Text('SGD')),
              ],
              selected: {settings.currencyMode},
              onSelectionChanged: (selection) =>
                  bloc.add(SettingsCurrencyModeChanged(selection.first)),
            ),
          ),
          const SizedBox(height: 16),
          Padding(
            padding: const EdgeInsets.only(left: 4, bottom: 8),
            child: Text(
              AppStrings.t(lang, 'geofenceSection'),
              style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w800),
            ),
          ),
          GeofenceCard(settings: settings),
        ],
      ),
    );
  }

  Widget _section({required String title, String? subtitle, required Widget child}) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w800)),
            if (subtitle != null) ...[
              const SizedBox(height: 2),
              Text(
                subtitle,
                style: const TextStyle(fontSize: 12, color: AppTheme.textSecondary),
              ),
            ],
            const SizedBox(height: 12),
            SizedBox(width: double.infinity, child: child),
          ],
        ),
      ),
    );
  }
}
