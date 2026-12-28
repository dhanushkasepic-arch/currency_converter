import 'package:decimal/decimal.dart';
import '../../../domain/entities/conversion.dart';
import '../base_event.dart';

abstract class ConverterEvent extends BaseEvent {}

class ConvertRequestedEvent extends ConverterEvent {
  final Currency from;
  final Currency to;
  final Decimal amount;

  ConvertRequestedEvent({
    required this.from,
    required this.to,
    required this.amount,
  });
}
