part of 'currency_converter_bloc.dart';

@freezed
sealed class CurrencyConverterEvent with _$CurrencyConverterEvent {
  const factory CurrencyConverterEvent.fetchRecommendation({
    required int type,
    required String cryptoCurrencyId,
    required String fiatCurrencyId,
    required double amount,
    required String amountCurrencyId,
  }) = _FetchRecommendation;

  /// Vuelve a estado inicial (p. ej. al invertir par o cambiar moneda).
  const factory CurrencyConverterEvent.reset() = _Reset;
}
