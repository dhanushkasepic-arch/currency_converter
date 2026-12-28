import 'package:dio/dio.dart';

import '../../../../core/error/exceptions.dart';
import '../../domain/entities/conversion.dart';
import '../models/conversion_model.dart';

abstract class RatesRemoteDataSource {
  Future<ConversionModel> getRate({required Currency from, required Currency to});
  //only needs to know from which currency to which currency for the request
}

class RatesRemoteDataSourceImpl implements RatesRemoteDataSource {
  final Dio dio;
  const RatesRemoteDataSourceImpl(this.dio); //needs dio provided


  @override
  Future<ConversionModel> getRate({required Currency from, required Currency to}) async {
    try {
      final response = await dio.get(
        'https://api.frankfurter.dev/v1/latest',
        queryParameters: {'base': from.name, 'symbols': to.name},
      );
      return ConversionModel.fromJson(response.data);
    } on DioException catch (e) {
      if (e.type == DioExceptionType.connectionError ||
          e.type == DioExceptionType.connectionTimeout) {
        throw NetworkException();
      }
      throw ServerException(e.message);
    }
  }
}