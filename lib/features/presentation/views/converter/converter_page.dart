// imports: decimal, material, flutter_bloc, conversion entity,
// base_state, converter_bloc, converter_event, converter_state

import 'package:decimal/decimal.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../domain/entities/conversion.dart';
import '../../bloc/base_state.dart';
import '../../bloc/converter/converter_bloc.dart';
import '../../bloc/converter/converter_event.dart';
import '../../bloc/converter/converter_state.dart';

class ConverterPage extends StatefulWidget {
  const ConverterPage({super.key});

  @override
  State<ConverterPage> createState() => _ConverterPageState();
}

class _ConverterPageState extends State<ConverterPage> {
  final amountController = TextEditingController();

  @override
  void dispose() {
    amountController.dispose();
    super.dispose();
  }

  void _onConvertPressed() {
    final amount = Decimal.tryParse(amountController.text);
    if (amount == null) return;

    context.read<ConverterBloc>().add(
      ConvertRequestedEvent(from: Currency.USD, to: Currency.EUR, amount: amount),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Currency converter')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: amountController,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: const InputDecoration(labelText: 'Amount in USD'),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: _onConvertPressed,
              child: const Text('Convert'),
            ),
            const SizedBox(height: 16),
            BlocBuilder<ConverterBloc, BaseState<ConverterState>>(
              builder: (context, state) => switch (state) {
                APILoadingState() => const CircularProgressIndicator(),
                ConverterSuccessState() => Text('${state.conversion.result} EUR'),

                ConnectionFailureState() => Text(state.error),
                ServerFailureState() => Text(state.error),
                _ => const Text('Enter an amount'),
              },
            ),
          ],
        ),
      ),
    );
  }
}