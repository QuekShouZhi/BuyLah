import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../domain/models/app_language.dart';
import '../../../domain/models/app_notification.dart';
import '../../core/localization/app_strings.dart';
import '../../core/themes/app_theme.dart';
import '../../dashboard/widgets/manual_cash_sheet.dart';
import '../../dashboard/widgets/set_budget_sheet.dart';
import '../../settings/bloc/settings_bloc.dart';
import '../bloc/notifications_bloc.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SettingsBloc, SettingsState>(
      builder: (context, settings) {
        return BlocBuilder<NotificationsBloc, NotificationsState>(
          builder: (context, state) {
            return _NotificationsLayout(lang: settings.language, state: state);
          },
        );
      },
    );
  }
}

class _NotificationsLayout extends StatelessWidget {
  final AppLanguage lang;
  final NotificationsState state;

  const _NotificationsLayout({required this.lang, required this.state});

  @override
  Widget build(BuildContext context) {
    final items = state.notifications;
    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        title: Text(
          AppStrings.t(lang, 'notifications'),
          style: const TextStyle(fontWeight: FontWeight.w800),
        ),
      ),
      body: items.isEmpty
          ? Center(child: Text(AppStrings.t(lang, 'noNotifications')))
          : ListView(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 40),
              children: [
                for (final item in items) ...[
                  _NotificationCard(lang: lang, item: item),
                  const SizedBox(height: 12),
                ],
              ],
            ),
    );
  }
}

class _NotificationCard extends StatelessWidget {
  final AppLanguage lang;
  final AppNotification item;

  const _NotificationCard({required this.lang, required this.item});

  @override
  Widget build(BuildContext context) {
    final isGeofence = item.type == NotificationType.geofence;
    final accent = isGeofence ? AppTheme.amber500 : AppTheme.sky600;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  isGeofence ? Icons.location_on_rounded : Icons.savings_rounded,
                  color: accent,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    item.title,
                    style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w800),
                  ),
                ),
                Text(
                  item.timeLabel,
                  style: const TextStyle(fontSize: 12, color: AppTheme.textSecondary),
                ),
                IconButton(
                  tooltip: 'Dismiss',
                  onPressed: () =>
                      context.read<NotificationsBloc>().add(NotificationsDismissed(item.id)),
                  icon: const Icon(Icons.close_rounded, size: 20),
                ),
              ],
            ),
            Text(item.message, style: const TextStyle(fontSize: 14)),
            const SizedBox(height: 10),
            FilledButton(
              onPressed: () {
                if (isGeofence) {
                  showManualCashSheet(context, prefillStore: item.storeName);
                } else {
                  showSetBudgetSheet(context);
                }
              },
              style: FilledButton.styleFrom(
                backgroundColor: accent,
                minimumSize: const Size(48, 48),
              ),
              child: Text(
                isGeofence ? AppStrings.t(lang, 'logCash') : AppStrings.t(lang, 'setBudget'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
