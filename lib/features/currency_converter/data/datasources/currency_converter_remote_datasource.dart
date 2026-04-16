import 'package:dio/dio.dart';

import '../../../../core/error/exceptions.dart';
import '../../../../core/network/api_constants.dart';
import '../../../../core/network/dio_client.dart';
import '../../../../core/network/query_param_formatters.dart';
import '../models/conversion_recommendation_model.dart';

abstract class CurrencyConverterRemoteDataSource {
  Future<ConversionRecommendationModel> getRecommendation({
    required int type,
    required String cryptoCurrencyId,
    required String fiatCurrencyId,
    required double amount,
    required String amountCurrencyId,
  });
}

class CurrencyConverterRemoteDataSourceImpl
    implements CurrencyConverterRemoteDataSource {
  final DioClient dioClient;

  CurrencyConverterRemoteDataSourceImpl(this.dioClient);

  @override
  Future<ConversionRecommendationModel> getRecommendation({
    required int type,
    required String cryptoCurrencyId,
    required String fiatCurrencyId,
    required double amount,
    required String amountCurrencyId,
  }) async {
    try {
      final response = await dioClient.dio.get<Map<String, dynamic>>(
        ApiConstants.recommendationsPath,
        queryParameters: <String, dynamic>{
          'type': type,
          'cryptoCurrencyId': cryptoCurrencyId,
          'fiatCurrencyId': fiatCurrencyId,
          'amount': formatAmountQueryParam(amount),
          'amountCurrencyId': amountCurrencyId,
        },
      );

      final data = response.data;
      if (data == null) {
        throw ServerException('Empty response from recommendations endpoint');
      }

      return ConversionRecommendationModel.fromJson(data, amount);
    } on DioException catch (error) {
      throw ServerException(error.message ?? 'Network request failed');
    }
  }
}
