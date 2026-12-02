part of 'main_shell_bloc.dart';

abstract class MainShellEvent extends Equatable {
  const MainShellEvent();

  @override
  List<Object?> get props => [];
}

class MainShellTabSelected extends MainShellEvent {
  final MainShellTab tab;
  const MainShellTabSelected(this.tab);

  @override
  List<Object?> get props => [tab];
}
