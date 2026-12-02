import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'main_shell_event.dart';
part 'main_shell_state.dart';

class MainShellBloc extends Bloc<MainShellEvent, MainShellState> {
  MainShellBloc() : super(const MainShellState()) {
    on<MainShellTabSelected>((event, emit) => emit(state.copyWith(currentTab: event.tab)));
  }
}
