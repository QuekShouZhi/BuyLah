import 'app_currency.dart';

/// Country detected from GPS. Decides the default currency.
enum AppCountry {
  my('MY', AppCurrency.myr),
  sg('SG', AppCurrency.sgd);

  final String code;
  final AppCurrency currency;

  const AppCountry(this.code, this.currency);
}
