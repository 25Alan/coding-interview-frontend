import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../entities/conversion_recommendation.dart';

abstract class CurrencyConverterRepository {
  Future<Either<Failure, ConversionRecommendation>> getRecommendation({
    required int type,
    required String cryptoCurrencyId,
    required String fiatCurrencyId,
    required double amount,
    required String amountCurrencyId,
  });
}
