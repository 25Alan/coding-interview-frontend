import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/error/failures.dart';
import '../entities/conversion_recommendation.dart';
import '../repositories/currency_converter_repository.dart';

class GetConversionRecommendation {
  final CurrencyConverterRepository repository;

  GetConversionRecommendation(this.repository);

  Future<Either<Failure, ConversionRecommendation>> call(
    GetConversionRecommendationParams params,
  ) {
    return repository.getRecommendation(
      type: params.type,
      cryptoCurrencyId: params.cryptoCurrencyId,
      fiatCurrencyId: params.fiatCurrencyId,
      amount: params.amount,
      amountCurrencyId: params.amountCurrencyId,
    );
  }
}

class GetConversionRecommendationParams extends Equatable {
  final int type;
  final String cryptoCurrencyId;
  final String fiatCurrencyId;
  final double amount;
  final String amountCurrencyId;

  const GetConversionRecommendationParams({
    required this.type,
    required this.cryptoCurrencyId,
    required this.fiatCurrencyId,
    required this.amount,
    required this.amountCurrencyId,
  });

  @override
  List<Object> get props => [
    type,
    cryptoCurrencyId,
    fiatCurrencyId,
    amount,
    amountCurrencyId,
  ];
}
