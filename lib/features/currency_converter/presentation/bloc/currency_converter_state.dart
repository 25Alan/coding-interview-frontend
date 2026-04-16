part of 'currency_converter_bloc.dart';

@freezed
sealed class CurrencyConverterState with _$CurrencyConverterState {
  const factory CurrencyConverterState.initial() = _Initial;
  const factory CurrencyConverterState.loading() = _Loading;
  const factory CurrencyConverterState.loaded({
    required ConversionRecommendation recommendation,
  }) = _Loaded;
  const factory CurrencyConverterState.error({required Failure failure}) =
      _Error;
}
