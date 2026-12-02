import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import 'data/repositories/grocery_repository.dart';
import 'data/repositories/grocery_repository_mock.dart';
import 'ui/core/themes/app_theme.dart';
import 'ui/dashboard/bloc/dashboard_bloc.dart';
import 'ui/item_category/bloc/item_category_bloc.dart';
import 'ui/main_shell/bloc/main_shell_bloc.dart';
import 'ui/main_shell/widgets/main_shell_screen.dart';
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
    return RepositoryProvider<GroceryRepository>(
      // Swap for a Supabase-backed repository when the backend is ready.
      create: (_) => const GroceryRepositoryMock(),
      // All BlocProviders are registered here, in one place.
      child: MultiBlocProvider(
        providers: [
          BlocProvider<SettingsBloc>(create: (_) => SettingsBloc()),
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
          BlocProvider<ItemCategoryBloc>(
            create: (context) => ItemCategoryBloc(
              repository: context.read<GroceryRepository>(),
            )..add(const ItemCategoryStarted()),
          ),
          BlocProvider<ScannerBloc>(
            create: (context) => ScannerBloc(
              repository: context.read<GroceryRepository>(),
            )..add(const ScannerStarted()),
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
