import 'package:currency_converter/features/domain/usecases/usecase.dart';
import 'package:decimal/decimal.dart';
import 'package:fpdart/fpdart.dart';

import '../../../../error/failures.dart';
import '../../entities/conversion.dart';
import '../../repositories/repository.dart';

class ConvertCurrencyParams {
  final Currency from;
  final Currency to;
  final Decimal amount;

  const ConvertCurrencyParams({
    required this.from,
    required this.to,
    required this.amount,
  });
}

class ConvertCurrencyUseCase
    extends UseCase<Conversion, ConvertCurrencyParams> {
  final Repository repository;

  ConvertCurrencyUseCase({required this.repository});

  @override
  Future<Either<Failure, Conversion>> call(ConvertCurrencyParams params) {
    return repository.convert(
      from: params.from,
      to: params.to,
      amount: params.amount,
    );
  }
}
