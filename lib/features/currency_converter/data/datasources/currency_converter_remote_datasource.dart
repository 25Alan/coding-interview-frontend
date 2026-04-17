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

  static String _dioErrorMessage(DioException error) {
    final data = error.response?.data;
    if (data is Map<String, dynamic>) {
      final err = data['error'];
      if (err is Map<String, dynamic>) {
        final m = err['message'];
        if (m is String && m.trim().isNotEmpty) return m;
      }
    }
    return error.message ?? 'Network request failed';
  }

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

      try {
        return ConversionRecommendationModel.fromJson(data, amount);
      } on FormatException catch (e) {
        throw ServerException(e.message);
      }
    } on DioException catch (error) {
      throw ServerException(_dioErrorMessage(error));
    }
  }
}
