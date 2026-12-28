import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../error/failures.dart';
import '../../../domain/usecases/convert_currency/convert_currency_usecase.dart';
import '../base_bloc.dart';
import '../base_state.dart';
import 'converter_event.dart';
import 'converter_state.dart';

class ConverterBloc
    extends BaseBloc<ConverterEvent, BaseState<ConverterState>> {
  final ConvertCurrencyUseCase convertCurrencyUseCase;

  ConverterBloc({required this.convertCurrencyUseCase})
    : super(ConverterInitial()) {
    on<ConvertRequestedEvent>(_onConvertRequested);
  }

  Future<void> _onConvertRequested(
    ConvertRequestedEvent event,
    Emitter<BaseState<ConverterState>> emit,
  ) async {
    emit(APILoadingState());

    final result = await convertCurrencyUseCase(
      ConvertCurrencyParams(
        from: event.from,
        to: event.to,
        amount: event.amount,
      ),
    );

    emit(
      result.fold(
        (failure) => switch (failure) {
          NetworkFailure() => ConnectionFailureState(error: failure.message),
          ServerFailure() => ServerFailureState(error: failure.message),
        },
        (conversion) => ConverterSuccessState(conversion: conversion),
      ),
    );
  }
}
