import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../domain/models/app_language.dart';
import '../../../domain/models/currency_mode.dart';
import '../../../domain/models/lifetime_stats.dart';
import '../../../domain/models/saved_store.dart';
import '../../core/localization/app_strings.dart';
import '../../core/themes/app_theme.dart';
import '../../settings/bloc/settings_bloc.dart';
import '../bloc/profile_bloc.dart';
import 'family_sharing_card.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SettingsBloc, SettingsState>(
      builder: (context, settings) {
        return BlocBuilder<ProfileBloc, ProfileState>(
          builder: (context, profile) {
            return _ProfileLayout(settings: settings, profile: profile);
          },
        );
      },
    );
  }
}

class _ProfileLayout extends StatelessWidget {
  final SettingsState settings;
  final ProfileState profile;

  const _ProfileLayout({required this.settings, required this.profile});

  AppLanguage get lang => settings.language;

  @override
  Widget build(BuildContext context) {
    final user = profile.profile;
    final stats = profile.stats;

    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        title: Text(
          AppStrings.t(lang, 'profile'),
          style: const TextStyle(fontWeight: FontWeight.w800),
        ),
      ),
      body: user == null
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 40),
              children: [
                _headerCard(user.name, user.initials, user.city),
                const SizedBox(height: 14),
                if (stats != null) _statsRow(stats),
                const SizedBox(height: 14),
                _storesCard(context),
                const SizedBox(height: 14),
                FamilySharingCard(lang: lang, family: profile.family),
              ],
            ),
    );
  }

  Widget _headerCard(String name, String initials, String city) {
    final currencyLabel =
        '${settings.currencyMode == CurrencyMode.auto ? 'Auto ' : ''}${settings.currencySymbol}';
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(5),
              decoration: const BoxDecoration(color: AppTheme.emerald50, shape: BoxShape.circle),
              child: Container(
                width: 74,
                height: 74,
                alignment: Alignment.center,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: LinearGradient(
                    colors: [AppTheme.emerald500, AppTheme.teal600],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: Text(
                  initials,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(name, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w800)),
                  Text(
                    AppStrings.t(lang, 'householdTracker'),
                    style: const TextStyle(fontSize: 13, color: AppTheme.textSecondary),
                  ),
                  const SizedBox(height: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                    decoration: BoxDecoration(
                      color: AppTheme.emerald50,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.circle, size: 8, color: AppTheme.emerald500),
                        const SizedBox(width: 6),
                        Flexible(
                          child: Text(
                            '$city, ${settings.detectedCountry.code} • $currencyLabel',
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w800,
                              color: AppTheme.emerald700,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _statsRow(LifetimeStats stats) {
    return Row(
      children: [
        _statTile('${stats.receiptsScanned}', AppStrings.t(lang, 'receipts'), AppTheme.emerald600),
        const SizedBox(width: 12),
        _statTile('${stats.cashLogs}', AppStrings.t(lang, 'cashLogs'), AppTheme.sky600),
        const SizedBox(width: 12),
        _statTile('${stats.marketsVisited}', AppStrings.t(lang, 'markets'), const Color(0xFFD97706)),
      ],
    );
  }

  Widget _statTile(String value, String label, Color color) {
    return Expanded(
      child: Card(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 16),
          child: Column(
            children: [
              Text(value, style: TextStyle(fontSize: 24, fontWeight: FontWeight.w800, color: color)),
              const SizedBox(height: 2),
              Text(
                label,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: AppTheme.textSecondary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _storesCard(BuildContext context) {
    final saved = profile.stores.where((s) => s.isSaved).toList();
    final available = profile.stores.where((s) => !s.isSaved).toList();

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    AppStrings.t(lang, 'savedSupermarketsMySg'),
                    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
                  ),
                ),
                TextButton(
                  onPressed: available.isEmpty ? null : () => _showAddSheet(context, available),
                  child: Text(
                    AppStrings.t(lang, 'addStore'),
                    style: const TextStyle(fontWeight: FontWeight.w800),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 6),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final store in saved)
                  InputChip(
                    label: Text(
                      '${store.country.code == 'SG' ? 'SG ' : ''}${store.name}',
                      style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700),
                    ),
                    backgroundColor: const Color(0xFFF8FAFC),
                    onDeleted: () =>
                        context.read<ProfileBloc>().add(ProfileStoreToggled(store.id)),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _showAddSheet(BuildContext context, List<SavedStore> available) {
    final bloc = context.read<ProfileBloc>();
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
      ),
      builder: (sheetContext) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 12),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                AppStrings.t(lang, 'savedSupermarketsMySg'),
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
              ),
              const SizedBox(height: 8),
              for (final store in available)
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  minTileHeight: 48,
                  title: Text(store.name, style: const TextStyle(fontWeight: FontWeight.w700)),
                  subtitle: Text(store.country.code),
                  trailing: const Icon(Icons.add_circle_rounded, color: AppTheme.emerald600),
                  onTap: () {
                    bloc.add(ProfileStoreToggled(store.id));
                    Navigator.of(sheetContext).pop();
                  },
                ),
            ],
          ),
        ),
      ),
    );
  }
}
