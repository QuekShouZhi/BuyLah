import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../data/repositories/user_repository.dart';
import '../../../domain/models/app_country.dart';
import '../../../domain/models/app_currency.dart';
import '../../../domain/models/app_language.dart';
import '../../../domain/models/currency_mode.dart';

part 'settings_event.dart';
part 'settings_state.dart';

class SettingsBloc extends Bloc<SettingsEvent, SettingsState> {
  final UserRepository _userRepository;

  SettingsBloc({required this._userRepository}) : super(const SettingsState()) {
    on<SettingsStarted>(_onStarted);

    on<SettingsLanguageChanged>(
      (event, emit) => emit(state.copyWith(language: event.language)),
    );

    on<SettingsCurrencyModeChanged>(
      (event, emit) => emit(state.copyWith(currencyMode: event.mode)),
    );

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

  /// Detects the country from GPS (used when the currency is set to Auto).
  Future<void> _onStarted(SettingsStarted event, Emitter<SettingsState> emit) async {
    final country = await _userRepository.detectCountry();
    emit(state.copyWith(detectedCountry: country));
  }
}
