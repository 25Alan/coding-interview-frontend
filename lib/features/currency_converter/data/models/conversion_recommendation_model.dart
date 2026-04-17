import '../../domain/entities/conversion_recommendation.dart';

class ConversionRecommendationModel extends ConversionRecommendation {
  const ConversionRecommendationModel({
    required super.exchangeRate,
    required super.inputAmount,
    required super.outputAmount,
  });

  factory ConversionRecommendationModel.fromJson(
    Map<String, dynamic> json,
    double amount,
  ) {
    final data = json['data'];
    if (data is! Map<String, dynamic>) {
      throw FormatException(
        'La API no devolvió ofertas para esta combinación (data vacío).',
      );
    }
    final byPrice = data['byPrice'];
    if (byPrice is! Map<String, dynamic>) {
      throw FormatException(
        'La API no devolvió ofertas para esta combinación (sin byPrice).',
      );
    }
    final raw = byPrice['fiatToCryptoExchangeRate'];
    final rate = switch (raw) {
      final num n => n.toDouble(),
      final String s => double.parse(s),
      _ => throw FormatException('Tasa de cambio con formato no soportado'),
    };
    return ConversionRecommendationModel(
      exchangeRate: rate,
      inputAmount: amount,
      outputAmount: amount * rate,
    );
  }
}
