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
    final rate = (json['data']['byPrice']['fiatToCryptoExchangeRate'] as num)
        .toDouble();
    return ConversionRecommendationModel(
      exchangeRate: rate,
      inputAmount: amount,
      outputAmount: amount * rate,
    );
  }
}
