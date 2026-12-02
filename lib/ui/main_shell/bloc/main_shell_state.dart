part of 'main_shell_bloc.dart';

/// Order matches the children of the shell's IndexedStack.
enum MainShellTab { dashboard, shoppingList, scanner, prices, aiAgent }

class MainShellState extends Equatable {
  final MainShellTab currentTab;

  const MainShellState({this.currentTab = MainShellTab.dashboard});

  MainShellState copyWith({MainShellTab? currentTab}) {
    return MainShellState(currentTab: currentTab ?? this.currentTab);
  }

  @override
  List<Object?> get props => [currentTab];
}
