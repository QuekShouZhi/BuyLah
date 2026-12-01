import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../settings/bloc/settings_bloc.dart';
import '../bloc/main_shell_bloc.dart';
import 'main_shell_layout.dart';

class MainShellPage extends StatelessWidget {
  const MainShellPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SettingsBloc, SettingsState>(
      builder: (context, settings) {
        return BlocBuilder<MainShellBloc, MainShellState>(
          builder: (context, shell) {
            return MainShellLayout(
              settings: settings,
              currentTab: shell.currentTab,
            );
          },
        );
      },
    );
  }
}
