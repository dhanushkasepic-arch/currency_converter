import 'package:currency_converter/features/domain/repositories/repository.dart';
import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';

import '../../features/data/datasources/remote_data_source.dart';
import '../../features/data/repositories/repository_impl.dart';

import '../../features/domain/usecases/convert_currency/convert_currency_usecase.dart';
import '../../features/presentation/bloc/converter/converter_bloc.dart';

final injection = GetIt.instance;

void setupDependencies() {
  // network
  injection.registerLazySingleton<Dio>(() => Dio());

  // data source
  injection.registerLazySingleton<RemoteDataSource>(
    () => RemoteDataSourceImpl(injection()),
  );

  // repository
  injection.registerLazySingleton<Repository>(
    () => RepositoryImpl(injection()),
  );

  // use cases
  injection.registerLazySingleton(
        () => ConvertCurrencyUseCase(repository: injection()),
  );

  injection.registerFactory<ConverterBloc>(
      ()=>ConverterBloc(convertCurrencyUseCase: injection())
  );
}
