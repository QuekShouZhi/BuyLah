import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../settings/bloc/settings_bloc.dart';
import '../bloc/shopping_list_bloc.dart';
import 'shopping_list_layout.dart';

class ShoppingListPage extends StatelessWidget {
  const ShoppingListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SettingsBloc, SettingsState>(
      builder: (context, settings) {
        return BlocBuilder<ShoppingListBloc, ShoppingListState>(
          builder: (context, shoppingList) {
            return ShoppingListLayout(
              settings: settings,
              shoppingList: shoppingList,
            );
          },
        );
      },
    );
  }
}
