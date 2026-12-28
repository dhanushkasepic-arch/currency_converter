
import '../../../domain/entities/conversion.dart';
import '../base_state.dart';

abstract class ConverterState extends BaseState<ConverterState> {}

class ConverterInitial extends ConverterState {}

class ConverterSuccessState extends ConverterState {
  final Conversion conversion;
  ConverterSuccessState({required this.conversion});

}