part of 'settings_bloc.dart';

class SettingsState extends Equatable {
  final AppLanguage language;
  final AppCurrency currency;
  final bool isLargeText;
  final bool isGeofenceEnabled;
  final int dwellMinutes; // 3 or 5 minutes anti-drive-through filter
  final bool exitSpendPromptEnabled;

  const SettingsState({
    this.language = AppLanguage.en,
    this.currency = AppCurrency.myr,
    this.isLargeText = false,
    this.isGeofenceEnabled = true,
    this.dwellMinutes = 3,
    this.exitSpendPromptEnabled = true,
  });

  String get currencySymbol => currency == AppCurrency.myr ? 'RM' : 'S\$';

  SettingsState copyWith({
    AppLanguage? language,
    AppCurrency? currency,
    bool? isLargeText,
    bool? isGeofenceEnabled,
    int? dwellMinutes,
    bool? exitSpendPromptEnabled,
  }) {
    return SettingsState(
      language: language ?? this.language,
      currency: currency ?? this.currency,
      isLargeText: isLargeText ?? this.isLargeText,
      isGeofenceEnabled: isGeofenceEnabled ?? this.isGeofenceEnabled,
      dwellMinutes: dwellMinutes ?? this.dwellMinutes,
      exitSpendPromptEnabled: exitSpendPromptEnabled ?? this.exitSpendPromptEnabled,
    );
  }

  @override
  List<Object?> get props => [
        language,
        currency,
        isLargeText,
        isGeofenceEnabled,
        dwellMinutes,
        exitSpendPromptEnabled,
      ];
}
