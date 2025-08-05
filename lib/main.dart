import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'features/counter/domain/usecase/decrement_counter.dart';
import 'features/counter/domain/usecase/increment_counter.dart';
import 'features/counter/domain/usecase/reset_counter.dart';
import 'features/counter/presentation/pages/counter_screen.dart';
import 'features/counter/presentation/bloc/counter_bloc.dart';
import 'features/counter/data/repositories/counter_repository_impl.dart';

void main() {
  final repository = CounterRepositoryImpl();

  runApp(
    BlocProvider(
      create: (_) => CounterBloc(
        incrementCounter: IncrementCounter(repository),
        decrementCounter: DecrementCounter(repository),
        resetCounter: ResetCounter(repository),
      ),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home: CounterScreen(),
      ),
    ),
  );
}
