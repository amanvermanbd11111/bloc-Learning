import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/usecase/decrement_counter.dart';
import '../../domain/usecase/increment_counter.dart';
import '../../domain/usecase/reset_counter.dart';
import 'counter_event.dart';
import 'counter_state.dart';

class CounterBloc extends Bloc<CounterEvent, CounterState> {
  final IncrementCounter incrementCounter;
  final DecrementCounter decrementCounter;
  final ResetCounter resetCounter;

  CounterBloc({
    required this.incrementCounter,
    required this.decrementCounter,
    required this.resetCounter,
  }) : super(CounterState(counterValue: 0)) {
    on<Increment>((event, emit) {
      emit(CounterState(counterValue: incrementCounter()));
    });
    on<Decrement>((event, emit) {
      emit(CounterState(counterValue: decrementCounter()));
    });
    on<Reset>((event, emit) {
      emit(CounterState(counterValue: resetCounter()));
    });
  }
}
