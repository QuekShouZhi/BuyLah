import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../dashboard/bloc/dashboard_bloc.dart';
import '../../main_shell/bloc/main_shell_bloc.dart';
import '../../settings/bloc/settings_bloc.dart';
import '../bloc/item_category_bloc.dart';
import 'item_category_layout.dart';

class ItemCategoryPage extends StatelessWidget {
  const ItemCategoryPage({super.key});

  void _onCategorySelected(BuildContext context, String categoryId) {
    context.read<DashboardBloc>().add(DashboardCategoryFilterChanged(categoryId));
    context.read<MainShellBloc>().add(const MainShellTabSelected(MainShellTab.dashboard));
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SettingsBloc, SettingsState>(
      builder: (context, settings) {
        return BlocBuilder<DashboardBloc, DashboardState>(
          builder: (context, dashboard) {
            return BlocBuilder<ItemCategoryBloc, ItemCategoryState>(
              builder: (context, itemCategory) {
                return ItemCategoryLayout(
                  lang: settings.language,
                  currencySymbol: settings.currencySymbol,
                  categories: dashboard.categories,
                  freshnessAlerts: itemCategory.freshnessAlerts,
                  onCategorySelected: (id) => _onCategorySelected(context, id),
                );
              },
            );
          },
        );
      },
    );
  }
}
