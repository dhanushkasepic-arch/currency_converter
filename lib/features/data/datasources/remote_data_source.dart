import 'package:dio/dio.dart';

import '../../../error/exceptions.dart';
import '../../domain/entities/conversion.dart';
import '../models/responses/conversion_model.dart';

abstract class RemoteDataSource {
  Future<ConversionModel> getRate({required Currency from, required Currency to});
  //only needs to know from which currency to which currency for the request
}

class RemoteDataSourceImpl implements RemoteDataSource {
  final Dio dio;
  const RemoteDataSourceImpl(this.dio); //needs dio provided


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