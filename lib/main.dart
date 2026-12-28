import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'core/service/dependency_injection.dart';
import 'features/presentation/bloc/converter/converter_bloc.dart';
import 'features/presentation/views/converter/converter_page.dart';

void main() {
  setupDependencies();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),


      home: BlocProvider(
        create: (_) => injection<ConverterBloc>(),
        child: const ConverterPage(),
      ),
    );
  }
}
