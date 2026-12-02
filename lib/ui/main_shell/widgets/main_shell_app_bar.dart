import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/localization/app_strings.dart';
import '../../core/themes/app_theme.dart';
import '../../notifications/bloc/notifications_bloc.dart';
import '../../notifications/widgets/notifications_screen.dart';
import '../../profile/bloc/profile_bloc.dart';
import '../../profile/widgets/profile_screen.dart';
import '../../settings/bloc/settings_bloc.dart';
import '../../settings/widgets/settings_screen.dart';

/// Left: avatar, greeting, app name and GPS country badge (opens Profile).
/// Right: notification bell (opens Notifications) and settings gear.
class MainShellAppBar extends StatelessWidget implements PreferredSizeWidget {
  final SettingsState settings;

  const MainShellAppBar({super.key, required this.settings});

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight + 1);

  void _openProfile(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(builder: (_) => const ProfileScreen()),
    );
  }

  void _openSettings(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(builder: (_) => const SettingsScreen()),
    );
  }

  Future<void> _openNotifications(BuildContext context) async {
    final bloc = context.read<NotificationsBloc>();
    await Navigator.of(context).push(
      MaterialPageRoute<void>(builder: (_) => const NotificationsScreen()),
    );
    // Everything shown on that screen counts as read once the user leaves it.
    bloc.add(const NotificationsAllMarkedRead());
  }

  @override
  Widget build(BuildContext context) {
    final lang = settings.language;
    final initials = context.select((ProfileBloc bloc) => bloc.state.profile?.initials ?? '?');
    final unreadCount = context.select((NotificationsBloc bloc) => bloc.state.unreadCount);

    return AppBar(
      backgroundColor: Colors.white,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      titleSpacing: 16,
      title: InkWell(
        onTap: () => _openProfile(context),
        borderRadius: BorderRadius.circular(14),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 5),
          child: Row(
            children: [
              Container(
                width: 38,
                height: 38,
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
                    fontSize: 14,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    AppStrings.t(lang, 'greeting'),
                    style: const TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w500,
                      color: AppTheme.textSecondary,
                    ),
                  ),
                  Row(
                    children: [
                      const Text(
                        'BuyLah',
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w800,
                          color: AppTheme.textPrimary,
                          height: 1.1,
                        ),
                      ),
                      const SizedBox(width: 6),
                      _countryBadge(),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
      actions: [
        IconButton(
          tooltip: AppStrings.t(lang, 'notifications'),
          onPressed: () => _openNotifications(context),
          icon: Stack(
            clipBehavior: Clip.none,
            children: [
              const Icon(Icons.notifications_none_rounded, size: 26, color: AppTheme.textPrimary),
              if (unreadCount > 0)
                Positioned(
                  right: 1,
                  top: 1,
                  child: Container(
                    width: 10,
                    height: 10,
                    decoration: BoxDecoration(
                      color: AppTheme.rose600,
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white, width: 1.5),
                    ),
                  ),
                ),
            ],
          ),
        ),
        IconButton(
          tooltip: AppStrings.t(lang, 'settings'),
          onPressed: () => _openSettings(context),
          icon: const Icon(Icons.settings_outlined, size: 25, color: AppTheme.textPrimary),
        ),
        const SizedBox(width: 4),
      ],
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(1),
        child: Container(color: const Color(0xFFF1F5F9), height: 1),
      ),
    );
  }

  /// Subtle GPS badge showing the detected country (MY / SG).
  Widget _countryBadge() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: const Color(0xFFF1F5F9),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.location_on_rounded, size: 10, color: AppTheme.textSecondary),
          const SizedBox(width: 2),
          Text(
            settings.detectedCountry.code,
            style: const TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w700,
              color: AppTheme.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}
