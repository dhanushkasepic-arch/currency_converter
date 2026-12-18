import 'package:decimal/decimal.dart';
import 'package:fpdart/fpdart.dart';

import '../../../../core/error/failures.dart';
import '../entities/conversion.dart';

abstract class RatesRepository {
  Future<Either<Failure, Conversion>> convert({
    required Currency from,
    required Currency to,
    required Decimal amount,
  });
}
