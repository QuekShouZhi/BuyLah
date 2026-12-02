import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../domain/models/app_currency.dart';
import '../../../domain/models/app_language.dart';

part 'settings_event.dart';
part 'settings_state.dart';

class SettingsBloc extends Bloc<SettingsEvent, SettingsState> {
  SettingsBloc() : super(const SettingsState()) {
    on<SettingsLanguageChanged>(
      (event, emit) => emit(state.copyWith(language: event.language)),
    );

    on<SettingsCurrencyToggled>((event, emit) {
      final next = state.currency == AppCurrency.myr ? AppCurrency.sgd : AppCurrency.myr;
      emit(state.copyWith(currency: next));
    });

    on<SettingsLargeTextToggled>(
      (event, emit) => emit(state.copyWith(isLargeText: !state.isLargeText)),
    );

    on<SettingsGeofenceToggled>(
      (event, emit) => emit(state.copyWith(isGeofenceEnabled: !state.isGeofenceEnabled)),
    );

    on<SettingsDwellMinutesChanged>(
      (event, emit) => emit(state.copyWith(dwellMinutes: event.minutes)),
    );

    on<SettingsExitSpendPromptToggled>(
      (event, emit) => emit(
        state.copyWith(exitSpendPromptEnabled: !state.exitSpendPromptEnabled),
      ),
    );
  }
}
