


import 'package:decimal/decimal.dart';
import 'package:fpdart/fpdart.dart';

import '../../../../core/error/failures.dart';
import '../entities/conversion.dart';
import '../repositories/rates_repository.dart';

class ConvertCurrency{

  final RatesRepository repository;

  const ConvertCurrency(this.repository);


   Future<Either<Failure, Conversion>> call({
    required Currency from,
    required Currency to,
    required Decimal amount,
  }) {
    return repository.convert(from: from, to: to, amount: amount);
  }

}


