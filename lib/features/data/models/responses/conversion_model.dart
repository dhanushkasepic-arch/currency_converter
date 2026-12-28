import 'package:decimal/decimal.dart';
import '../../../domain/entities/conversion.dart';

class ConversionModel {
  final Currency from;
  final Currency to;
  final Decimal rate;
  final DateTime rateDate;

  const ConversionModel({
    required this.from,
    required this.to,
    required this.rate,
    required this.rateDate,
  });

  factory ConversionModel.fromJson(Map<String, dynamic> json) {
    final rates = json['rates'] as Map<String, dynamic>;
    final entry = rates.entries.first;
    //entry means map entry
    //first takes the first(and only) pair.
    //-------------------------------------------------------------------------

    return ConversionModel(
      from: Currency.values.byName(json['base'] as String),
      to: Currency.values.byName(entry.key),

      //some complex values like Decimal,DateTime and when
      // strings need to be converted to int or double--- parse is required
      rate: Decimal.parse(entry.value.toString()),
      rateDate: DateTime.parse(json['date'] as String),
    );
  }

  //---------------------------------------------------------------------------
  /// Builds the domain entity once we know the user's amount.
  Conversion toEntity({required Decimal amount}) {
    return Conversion(
      from: from,
      to: to,
      amount: amount,
      rate: rate,
      result: amount * rate,
      rateDate: rateDate,
      transactionDate: DateTime.now(),
    );
  }
}
