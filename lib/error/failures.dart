import 'package:equatable/equatable.dart';

sealed class Failure extends Equatable {
  //sealed means every subclass must be in this file
  final String message;

  const Failure(this.message);

  @override
  List<Object?> get props => [message];
}

class ServerFailure extends Failure {
  const ServerFailure({String message = 'Something went wrong on the server.'})
    : super(message);
}

class NetworkFailure extends Failure {
  const NetworkFailure({String message = 'No internet connection.'})
    : super(message);
}

//--------------------------------------------------------------------------
//Dart has a shorthand that does both in one step, called a super parameter:
//  class NetworkFailure extends Failure {
//    const NetworkFailure([super.message = 'No internet connection.']);
//  }
//--------------------------------------------------------------------------