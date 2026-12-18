import 'package:decimal/decimal.dart';
import 'package:equatable/equatable.dart';

enum Currency {
  USD,
  EUR,
  GBP,
  JPY,
  AUD,
  CAD,
  CHF,
  CNY,
  SEK,
  NZD
} //todo available currency list obtained and stored

class Conversion extends Equatable {
  final Currency from;
  final Currency to;
  final Decimal amount;
  final Decimal result;
  final Decimal rate;
  final DateTime rateDate;
  final DateTime transactionDate;


  const Conversion({required this.from, required this.to, required this.amount, required this.result, required this.rate, required this.rateDate, required this.transactionDate});
  @override
  List<Object?> get props => [from, to, amount, result, rate, rateDate, transactionDate];
}