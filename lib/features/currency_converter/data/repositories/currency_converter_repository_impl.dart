import 'package:dartz/dartz.dart';

import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/conversion_recommendation.dart';
import '../../domain/repositories/currency_converter_repository.dart';
import '../datasources/currency_converter_remote_datasource.dart';

class CurrencyConverterRepositoryImpl implements CurrencyConverterRepository {
  final CurrencyConverterRemoteDataSource remoteDataSource;

  CurrencyConverterRepositoryImpl(this.remoteDataSource);

  @override
  Future<Either<Failure, ConversionRecommendation>> getRecommendation({
    required int type,
    required String cryptoCurrencyId,
    required String fiatCurrencyId,
    required double amount,
    required String amountCurrencyId,
  }) async {
    try {
      final recommendation = await remoteDataSource.getRecommendation(
        type: type,
        cryptoCurrencyId: cryptoCurrencyId,
        fiatCurrencyId: fiatCurrencyId,
        amount: amount,
        amountCurrencyId: amountCurrencyId,
      );
      return Right(recommendation);
    } on ServerException catch (error) {
      return Left(ServerFailure(error.message));
    } catch (_) {
      return const Left(UnexpectedFailure());
    }
  }
}
