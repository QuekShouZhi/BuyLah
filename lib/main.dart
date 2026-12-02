import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import 'data/repositories/agent_repository.dart';
import 'data/repositories/agent_repository_mock.dart';
import 'data/repositories/grocery_repository.dart';
import 'data/repositories/grocery_repository_mock.dart';
import 'data/repositories/price_repository.dart';
import 'data/repositories/price_repository_mock.dart';
import 'data/repositories/user_repository.dart';
import 'data/repositories/user_repository_mock.dart';
import 'data/services/speech_service.dart';
import 'data/services/speech_service_mock.dart';
import 'ui/ai_agent/bloc/ai_agent_bloc.dart';
import 'ui/core/themes/app_theme.dart';
import 'ui/dashboard/bloc/dashboard_bloc.dart';
import 'ui/main_shell/bloc/main_shell_bloc.dart';
import 'ui/main_shell/widgets/main_shell_screen.dart';
import 'ui/notifications/bloc/notifications_bloc.dart';
import 'ui/prices/bloc/prices_bloc.dart';
import 'ui/profile/bloc/profile_bloc.dart';
import 'ui/scanner/bloc/scanner_bloc.dart';
import 'ui/settings/bloc/settings_bloc.dart';
import 'ui/shopping_list/bloc/shopping_list_bloc.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const BuyLahApp());
}

class BuyLahApp extends StatelessWidget {
  const BuyLahApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      // Swap the mocks for Supabase-backed repositories when the backend is ready.
      providers: [
        RepositoryProvider<GroceryRepository>(create: (_) => const GroceryRepositoryMock()),
        RepositoryProvider<PriceRepository>(create: (_) => const PriceRepositoryMock()),
        RepositoryProvider<UserRepository>(create: (_) => const UserRepositoryMock()),
        RepositoryProvider<AgentRepository>(create: (_) => const AgentRepositoryMock()),
        RepositoryProvider<SpeechService>(create: (_) => const SpeechServiceMock()),
      ],
      // All BlocProviders are registered here, in one place.
      child: MultiBlocProvider(
        providers: [
          BlocProvider<SettingsBloc>(
            create: (context) => SettingsBloc(
              userRepository: context.read<UserRepository>(),
            )..add(const SettingsStarted()),
          ),
          BlocProvider<MainShellBloc>(create: (_) => MainShellBloc()),
          BlocProvider<DashboardBloc>(
            create: (context) => DashboardBloc(
              repository: context.read<GroceryRepository>(),
            )..add(const DashboardStarted()),
          ),
          BlocProvider<ShoppingListBloc>(
            create: (context) => ShoppingListBloc(
              repository: context.read<GroceryRepository>(),
            )..add(const ShoppingListStarted()),
          ),
          BlocProvider<PricesBloc>(
            create: (context) => PricesBloc(
              repository: context.read<PriceRepository>(),
            )..add(const PricesStarted()),
          ),
          BlocProvider<ScannerBloc>(
            create: (context) => ScannerBloc(
              groceryRepository: context.read<GroceryRepository>(),
              agentRepository: context.read<AgentRepository>(),
              speechService: context.read<SpeechService>(),
            )..add(const ScannerStarted()),
          ),
          BlocProvider<AiAgentBloc>(
            create: (context) => AiAgentBloc(
              repository: context.read<AgentRepository>(),
              speechService: context.read<SpeechService>(),
            )..add(const AiAgentStarted()),
          ),
          BlocProvider<NotificationsBloc>(
            create: (context) => NotificationsBloc(
              repository: context.read<UserRepository>(),
            )..add(const NotificationsStarted()),
          ),
          BlocProvider<ProfileBloc>(
            create: (context) => ProfileBloc(
              repository: context.read<UserRepository>(),
            )..add(const ProfileStarted()),
          ),
        ],
        child: BlocBuilder<SettingsBloc, SettingsState>(
          builder: (context, settings) {
            return MaterialApp(
              title: 'BuyLah',
              debugShowCheckedModeBanner: false,
              theme: AppTheme.lightTheme,
              builder: (context, child) {
                final mediaQuery = MediaQuery.of(context);
                return MediaQuery(
                  data: mediaQuery.copyWith(
                    textScaler: TextScaler.linear(settings.isLargeText ? 1.15 : 1.0),
                  ),
                  child: child ?? const SizedBox.shrink(),
                );
              },
              home: const MainShellScreen(),
            );
          },
        ),
      ),
    );
  }
}
