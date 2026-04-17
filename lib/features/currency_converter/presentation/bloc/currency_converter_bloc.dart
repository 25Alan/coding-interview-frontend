import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/conversion_recommendation.dart';
import '../../domain/usecases/get_conversion_recommendation.dart';
import '../../../../core/error/failures.dart';

part 'currency_converter_bloc.freezed.dart';
part 'currency_converter_event.dart';
part 'currency_converter_state.dart';

class CurrencyConverterBloc
    extends Bloc<CurrencyConverterEvent, CurrencyConverterState> {
  final GetConversionRecommendation getConversionRecommendation;

  CurrencyConverterBloc({required this.getConversionRecommendation})
    : super(const CurrencyConverterState.initial()) {
    on<_FetchRecommendation>(_onFetchRecommendation);
    on<_Reset>((_, emit) => emit(const CurrencyConverterState.initial()));
  }

  Future<void> _onFetchRecommendation(
    _FetchRecommendation event,
    Emitter<CurrencyConverterState> emit,
  ) async {
    emit(const CurrencyConverterState.loading());

    final result = await getConversionRecommendation(
      GetConversionRecommendationParams(
        type: event.type,
        cryptoCurrencyId: event.cryptoCurrencyId,
        fiatCurrencyId: event.fiatCurrencyId,
        amount: event.amount,
        amountCurrencyId: event.amountCurrencyId,
      ),
    );

    result.fold(
      (failure) => emit(CurrencyConverterState.error(failure: failure)),
      (recommendation) =>
          emit(CurrencyConverterState.loaded(recommendation: recommendation)),
    );
  }
}
