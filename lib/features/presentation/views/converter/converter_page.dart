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
  Currency from = Currency.USD;
  Currency to = Currency.EUR;

  final amountController = TextEditingController();

  @override
  void dispose() {
    amountController.dispose();
    super.dispose();
  }

  void _onConvertPressed() {
    final amount = Decimal.tryParse(amountController.text);
    if (amount == null) return;
    if (from == to) return;

    context.read<ConverterBloc>().add(
      ConvertRequestedEvent(from: from, to: to, amount: amount),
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
            Row(
              children: [
                DropdownButton<Currency>(
                  value: from,
                  items: Currency.values
                      .map(
                        (c) => DropdownMenuItem(value: c, child: Text(c.name)),
                      )
                      .toList(),
                  onChanged: (value) {
                    if (value == null) return;
                    setState(() => from = value);
                  },
                ),
                const SizedBox(width: 16),
                DropdownButton<Currency>(
                  value: to,
                  items: Currency.values
                      .map(
                        (c) => DropdownMenuItem(value: c, child: Text(c.name)),
                      )
                      .toList(),
                  onChanged: (value) {
                    if (value == null) return;
                    setState(() => to = value);
                  },
                ),
              ],
            ),
            TextField(
              controller: amountController,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),

              decoration: InputDecoration(labelText: 'Amount in ${from.name}'),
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
                ConverterSuccessState() => Column(
                  children: [
                    Text(
                      '${state.conversion.result} ${state.conversion.to.name}',
                    ),
                    Text(
                      'Rate from ${state.conversion.rateDate.toString().split(' ').first}',
                    ),
                  ],
                ),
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
