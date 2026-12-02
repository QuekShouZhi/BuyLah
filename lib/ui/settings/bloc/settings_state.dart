part of 'settings_bloc.dart';

class SettingsState extends Equatable {
  final AppLanguage language;
  final CurrencyMode currencyMode;
  final AppCountry detectedCountry;
  final bool isLargeText;
  final bool isGeofenceEnabled;
  final int dwellMinutes; // 3 or 5 minutes anti-drive-through filter
  final bool exitSpendPromptEnabled;

  const SettingsState({
    this.language = AppLanguage.en,
    this.currencyMode = CurrencyMode.auto,
    this.detectedCountry = AppCountry.my,
    this.isLargeText = false,
    this.isGeofenceEnabled = true,
    this.dwellMinutes = 3,
    this.exitSpendPromptEnabled = true,
  });

  /// The currency actually used: Auto follows the GPS country.
  AppCurrency get currency => switch (currencyMode) {
        CurrencyMode.myr => AppCurrency.myr,
        CurrencyMode.sgd => AppCurrency.sgd,
        CurrencyMode.auto => detectedCountry.currency,
      };

  String get currencySymbol => currency == AppCurrency.myr ? 'RM' : 'S\$';

  SettingsState copyWith({
    AppLanguage? language,
    CurrencyMode? currencyMode,
    AppCountry? detectedCountry,
    bool? isLargeText,
    bool? isGeofenceEnabled,
    int? dwellMinutes,
    bool? exitSpendPromptEnabled,
  }) {
    return SettingsState(
      language: language ?? this.language,
      currencyMode: currencyMode ?? this.currencyMode,
      detectedCountry: detectedCountry ?? this.detectedCountry,
      isLargeText: isLargeText ?? this.isLargeText,
      isGeofenceEnabled: isGeofenceEnabled ?? this.isGeofenceEnabled,
      dwellMinutes: dwellMinutes ?? this.dwellMinutes,
      exitSpendPromptEnabled: exitSpendPromptEnabled ?? this.exitSpendPromptEnabled,
    );
  }

  @override
  List<Object?> get props => [
        language,
        currencyMode,
        detectedCountry,
        isLargeText,
        isGeofenceEnabled,
        dwellMinutes,
        exitSpendPromptEnabled,
      ];
}
