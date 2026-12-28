import 'package:decimal/decimal.dart';
import 'package:fpdart/fpdart.dart';

import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/conversion.dart';
import '../../domain/repositories/rates_repository.dart';
import '../datasources/rates_remote_data_source.dart';

class RatesRepositoryImpl implements RatesRepository {
  final RatesRemoteDataSource remoteDataSource;

  const RatesRepositoryImpl(this.remoteDataSource);

  @override
  Future<Either<Failure, Conversion>> convert({
    required Currency from,
    required Currency to,
    required Decimal amount,
  }) async {
    try {
      final model = await remoteDataSource.getRate(from: from, to: to);

      final conversion = Conversion(
        from: model.from,
        to: model.to,
        amount: amount,
        result: amount * model.rate,
        rate: model.rate,
        rateDate: model.rateDate,
        transactionDate: DateTime.now(),
      );

      return Right(conversion);
    } on NetworkException {
      return Left(NetworkFailure());
    } on ServerException catch (e) {
      return Left(
        ServerFailure(
          message: e.message ?? 'Something went wrong on the server.',
        ),
      );
    }
  }
}
