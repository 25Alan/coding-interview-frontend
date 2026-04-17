import 'package:get_it/get_it.dart';

import '../theme/theme_cubit.dart';
import '../../features/currency_converter/data/datasources/currency_converter_remote_datasource.dart';
import '../../features/currency_converter/data/repositories/currency_converter_repository_impl.dart';
import '../../features/currency_converter/domain/repositories/currency_converter_repository.dart';
import '../../features/currency_converter/domain/usecases/get_conversion_recommendation.dart';
import '../../features/currency_converter/presentation/bloc/currency_converter_bloc.dart';
import '../network/dio_client.dart';

final sl = GetIt.instance;

Future<void> initDependencies() async {
  _registerCore();
  _registerCurrencyConverterFeature();
}

void _registerCore() {
  sl.registerLazySingleton<DioClient>(DioClient.new);
  sl.registerLazySingleton<ThemeCubit>(ThemeCubit.new);
}

void _registerCurrencyConverterFeature() {
  sl.registerLazySingleton<CurrencyConverterRemoteDataSource>(
    () => CurrencyConverterRemoteDataSourceImpl(sl()),
  );

  sl.registerLazySingleton<CurrencyConverterRepository>(
    () => CurrencyConverterRepositoryImpl(sl()),
  );

  sl.registerLazySingleton<GetConversionRecommendation>(
    () => GetConversionRecommendation(sl()),
  );

  sl.registerFactory<CurrencyConverterBloc>(
    () => CurrencyConverterBloc(getConversionRecommendation: sl()),
  );
}
