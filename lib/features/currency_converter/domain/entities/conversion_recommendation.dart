import 'package:equatable/equatable.dart';

class ConversionRecommendation extends Equatable {
  final double exchangeRate;
  final double inputAmount;
  final double outputAmount;

  const ConversionRecommendation({
    required this.exchangeRate,
    required this.inputAmount,
    required this.outputAmount,
  });

  @override
  List<Object> get props => [exchangeRate, inputAmount, outputAmount];
}
