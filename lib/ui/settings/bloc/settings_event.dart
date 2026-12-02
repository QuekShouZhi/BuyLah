part of 'settings_bloc.dart';

abstract class SettingsEvent extends Equatable {
  const SettingsEvent();

  @override
  List<Object?> get props => [];
}

class SettingsLanguageChanged extends SettingsEvent {
  final AppLanguage language;
  const SettingsLanguageChanged(this.language);

  @override
  List<Object?> get props => [language];
}

class SettingsCurrencyToggled extends SettingsEvent {
  const SettingsCurrencyToggled();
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
