import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'features/bmi/presentation/bmi_input_screen.dart';
import 'features/bmi/bloc/bmi_bloc.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: BlocProvider(
        create: (_) => BmiBloc(),
        child: const BmiInputScreen(),
      ),
    );
  }
}
