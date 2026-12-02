part of 'settings_bloc.dart';

abstract class SettingsEvent extends Equatable {
  const SettingsEvent();

  @override
  List<Object?> get props => [];
}

/// Detect the country from GPS.
class SettingsStarted extends SettingsEvent {
  const SettingsStarted();
}

class SettingsLanguageChanged extends SettingsEvent {
  final AppLanguage language;
  const SettingsLanguageChanged(this.language);

  @override
  List<Object?> get props => [language];
}

class SettingsCurrencyModeChanged extends SettingsEvent {
  final CurrencyMode mode;
  const SettingsCurrencyModeChanged(this.mode);

  @override
  List<Object?> get props => [mode];
}

class SettingsLargeTextToggled extends SettingsEvent {
  const SettingsLargeTextToggled();
}

class SettingsGeofenceToggled extends SettingsEvent {
  const SettingsGeofenceToggled();
}

class SettingsDwellMinutesChanged extends SettingsEvent {
  final int minutes;
  const SettingsDwellMinutesChanged(this.minutes);

  @override
  List<Object?> get props => [minutes];
}

class SettingsExitSpendPromptToggled extends SettingsEvent {
  const SettingsExitSpendPromptToggled();
}
